"""Direct tests of the reviewed wet vent drainage trace, independent of Lean dispatch."""

import importlib.util
import unittest

from wet_vent_ifc import trace_path

TOILET, S1, J1, BEND, S2, J2, S3, U1, U2, MAIN = (
    "toilet",
    "segment-1",
    "junction-1",
    "bend",
    "segment-2",
    "junction-2",
    "segment-3",
    "upstream-1",
    "upstream-2",
    "main",
)
PATH = [S1, J1, BEND, S2, J2, S3]


def reviewed():
    return {
        "path": list(PATH),
        "junctions": [J1, J2],
        "pathConfirmed": True,
        "junctionsConfirmed": True,
    }


class Interface(unittest.TestCase):
    def rejected(self, problem, entry, toilet=None, trace=None):
        with self.assertRaisesRegex(ValueError, problem):
            trace_path(toilet, entry, {} if trace is None else trace)

    def test_records(self):
        for trace in (None, [], "trace"):
            with self.assertRaisesRegex(ValueError, "private trace"):
                trace_path(None, reviewed(), trace)
        for entry in (None, [], "path"):
            self.rejected("path record", entry)

    def test_confirmations(self):
        for key in ("pathConfirmed", "junctionsConfirmed"):
            entry = reviewed()
            del entry[key]
            self.rejected("confirm the reviewed", entry)
            for value in (False, 1, "true", None):
                with self.subTest(key=key, value=value):
                    self.rejected("confirm the reviewed", {**reviewed(), key: value})

    def test_identifier_lists(self):
        for key in ("path", "junctions"):
            entry = reviewed()
            del entry[key]
            self.rejected("unique path and junction", entry)
            for value in ([], (J1,), {J1: True}, J1, [J1, J1], [J1, 1], [" "], None):
                with self.subTest(key=key, value=value):
                    self.rejected(
                        "unique path and junction", {**reviewed(), key: value}
                    )

    def test_junction_order(self):
        for junctions in ([J2, J1], [J1, "other"], ["other"]):
            with self.subTest(junctions=junctions):
                self.rejected("flow order", {**reviewed(), "junctions": junctions})

    def test_toilet_object(self):
        for toilet in (None, TOILET, object()):
            self.rejected("IfcSanitaryTerminal TOILETPAN", reviewed(), toilet)


@unittest.skipUnless(
    importlib.util.find_spec("ifcopenshell"), "optional IFC dependency"
)
class ModelCase(unittest.TestCase):
    schema = "IFC4"

    def setUp(self):
        import ifcopenshell

        self.model = ifcopenshell.file(schema=self.schema)
        self.ports = {}
        self.edges = {}
        self.items = {
            TOILET: self.element("IfcSanitaryTerminal", TOILET, "TOILETPAN"),
            BEND: self.element("IfcPipeFitting", BEND, "BEND"),
        }
        for guid in (J1, J2):
            self.items[guid] = self.element("IfcPipeFitting", guid, "JUNCTION")
        for guid in (S1, S2, S3, U1, U2):
            self.items[guid] = self.element("IfcPipeSegment", guid, "RIGIDSEGMENT")
        # S2 and U2 use the IFC4 HasPorts relationship; all others nest ports.
        previous = self.port(TOILET, "out")
        for guid in PATH:
            sink = self.port(guid, "in", "SINK", nested=guid != S2)
            self.connect(previous, sink)
            previous = self.port(guid, "out", nested=guid != S2)
        for upstream, junction in ((U1, J1), (U2, J2)):
            self.connect(
                self.port(upstream, "out", nested=upstream != U2),
                self.port(junction, "branch", "SINK"),
            )
        self.entry = reviewed()
        self.toilet = self.items[TOILET]

    def element(self, kind, guid, predefined):
        return self.model.create_entity(kind, GlobalId=guid, PredefinedType=predefined)

    def port(self, owner, name, flow="SOURCE", nested=True, **changes):
        guid = f"{owner}/{name}"
        port = self.ports[guid] = self.model.create_entity(
            "IfcDistributionPort",
            GlobalId=guid,
            **{
                "FlowDirection": flow,
                "PredefinedType": "PIPE",
                "SystemType": "DRAINAGE",
                **changes,
            },
        )
        self.own(port, self.items[owner], nested)
        return port

    def own(self, port, owner, nested=True):
        if nested:
            return self.model.create_entity(
                "IfcRelNests",
                GlobalId=f"nest/{port.GlobalId}/{owner.GlobalId}",
                RelatingObject=owner,
                RelatedObjects=[port],
            )
        return self.model.create_entity(
            "IfcRelConnectsPortToElement",
            GlobalId=f"has/{port.GlobalId}/{owner.GlobalId}",
            RelatingPort=port,
            RelatedElement=owner,
        )

    def connect(self, source, sink, realizing=None):
        guid = f"{source.GlobalId}>{sink.GlobalId}"
        edge = self.edges[guid] = self.model.create_entity(
            "IfcRelConnectsPorts",
            GlobalId=guid,
            RelatingPort=source,
            RelatedPort=sink,
            RealizingElement=realizing,
        )
        return edge

    def system(self, guid, *members, kind="DRAINAGE"):
        group = self.model.create_entity(
            "IfcDistributionSystem", GlobalId=guid, PredefinedType=kind
        )
        self.model.create_entity(
            "IfcRelAssignsToGroup",
            GlobalId=f"assign/{guid}",
            RelatedObjects=list(members),
            RelatingGroup=group,
        )
        return group

    def traced(self):
        trace = {}
        return trace_path(self.toilet, self.entry, trace), trace

    def rejected(self, problem):
        with self.assertRaisesRegex(ValueError, problem):
            trace_path(self.toilet, self.entry, {})


class Reviewed(ModelCase):
    def test_downstream_junctions(self):
        count, trace = self.traced()
        self.assertEqual(count, 1)
        self.assertEqual(trace["toilet"], TOILET)
        self.assertIsNone(trace["system"])
        self.assertEqual([s["element"] for s in trace["steps"]], PATH)
        self.assertEqual(
            [s["kind"] for s in trace["steps"]],
            ["IfcPipeSegment", "JUNCTION", "BEND"]
            + ["IfcPipeSegment", "JUNCTION"]
            + ["IfcPipeSegment"],
        )
        self.assertEqual(
            trace["steps"][0],
            {
                "element": S1,
                "kind": "IfcPipeSegment",
                "edge": f"{TOILET}/out>{S1}/in",
                "source": f"{TOILET}/out",
                "sink": f"{S1}/in",
            },
        )
        self.assertEqual(
            trace["inlets"],
            {
                J1: {
                    "edge": f"{U1}/out>{J1}/branch",
                    "source": f"{U1}/out",
                    "sink": f"{J1}/branch",
                    "segment": U1,
                },
                J2: {
                    "edge": f"{U2}/out>{J2}/branch",
                    "source": f"{U2}/out",
                    "sink": f"{J2}/branch",
                    "segment": U2,
                },
            },
        )
        self.assertEqual(trace["outlet"], {"port": f"{S3}/out"})
        self.assertEqual((trace["joined"], trace["downstream"]), (J1, [J2]))

    def test_no_decision_in_entry(self):
        before = reviewed()
        self.traced()
        self.assertEqual(self.entry, before)

    def test_last_fixture_connection(self):
        # Ending the reviewed path before the second junction leaves none downstream.
        self.model.remove(self.edges[f"{S2}/out>{J2}/in"])
        self.entry.update(path=[S1, J1, BEND, S2], junctions=[J1])
        count, trace = self.traced()
        self.assertEqual(count, 0)
        self.assertEqual(trace["downstream"], [])

    def test_connected_boundary(self):
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")
        self.connect(self.ports[f"{S3}/out"], self.port(MAIN, "in", "SINK"))
        count, trace = self.traced()
        self.assertEqual(count, 1)
        self.assertEqual(
            trace["outlet"],
            {
                "port": f"{S3}/out",
                "edge": f"{S3}/out>{MAIN}/in",
                "sink": f"{MAIN}/in",
                "element": MAIN,
            },
        )

    def test_one_system(self):
        elements = [self.items[g] for g in (TOILET, *PATH, U1)]
        self.system("drain", *elements, self.ports[f"{U2}/out"])
        self.assertEqual(self.traced()[1]["system"], "drain")
        self.system("drain-2", self.items[U2])
        self.rejected("reconcile one drainage system")

    def test_assigned_system(self):
        supply = self.system("supply", self.toilet, kind="DOMESTICCOLDWATER")
        self.assertEqual(supply.PredefinedType, "DOMESTICCOLDWATER")
        self.system("drain", *(self.items[g] for g in (TOILET, *PATH, U1, U2)))
        count, trace = self.traced()
        self.assertEqual((count, trace["system"]), (1, "drain"))

    def test_partial_system(self):
        self.system("drain", *(self.items[g] for g in (TOILET, S1, J1)))
        self.rejected("drainage system")

    def test_other_upstream_system(self):
        self.system("drain", *(self.items[g] for g in (TOILET, *PATH, U1)))
        self.system("other", self.items[U2])
        self.rejected("same drainage system")

    def test_port_system_type(self):
        self.system("vent", self.ports[f"{S2}/in"], kind="VENTILATION")
        self.rejected("reconcile port and assigned distribution system")


class Subject(ModelCase):
    def test_other_fixtures(self):
        for kind, predefined in (
            ("IfcSanitaryTerminal", "WASHHANDBASIN"),
            ("IfcSanitaryTerminal", "URINAL"),
            ("IfcSanitaryTerminal", None),
            ("IfcPipeSegment", "RIGIDSEGMENT"),
        ):
            with self.subTest(kind=kind, predefined=predefined):
                other = self.element(kind, "other", predefined)
                self.toilet = other
                self.rejected("IfcSanitaryTerminal TOILETPAN")
                self.model.remove(other)

    def test_toilet_in_path(self):
        self.entry["path"].append(TOILET)
        self.rejected("exclude the toilet")

    def test_toilet_inlet(self):
        self.port(TOILET, "in", "SINK")
        self.rejected("no inlet on the toilet")

    def test_toilet_second_outlet(self):
        self.port(TOILET, "overflow")
        self.rejected("one drainage outlet")

    def test_toilet_without_ports(self):
        self.toilet = self.items[TOILET] = self.element(
            "IfcSanitaryTerminal", "spare", "TOILETPAN"
        )
        self.rejected("one drainage outlet")

    def test_toilet_supply_port(self):
        self.port(TOILET, "cold", "SINK", SystemType="DOMESTICCOLDWATER")
        self.rejected("explicit drainage pipe ports")


class OtherSchema(ModelCase):
    schema = "IFC4X3"

    def test_schema(self):
        self.rejected("IFC4 IfcSanitaryTerminal")


class Manifest(ModelCase):
    def test_path_order(self):
        for path in (
            [J1, S1, BEND, S2, J2, S3],
            [S1, J1, S2, BEND, J2, S3],
            [S1, J1, S2, J2, S3],
            [J1, BEND, S2, J2, S3],
            [S1, J1, BEND, S2, J2, S3, U1],
            [S1, J1, BEND, S2, J2, "unknown"],
        ):
            with self.subTest(path=path):
                self.entry["path"] = path
                if path[-1] == U1:
                    self.rejected("outside connection of the same drainage system")
                else:
                    self.rejected("reviewed path in flow order")

    def test_boundary(self):
        for path, junctions in (
            ([S1, J1, BEND, S2, J2], [J1, J2]),
            ([S1, J1, BEND], [J1]),
            ([S1, J1], [J1]),
        ):
            with self.subTest(path=path):
                self.entry.update(path=path, junctions=junctions)
                self.rejected("pipe segment boundary")

    def test_unreviewed_junction(self):
        for junctions in ([J1], [J2]):
            with self.subTest(junctions=junctions):
                self.entry["junctions"] = junctions
                self.rejected("every two-inlet junction")

    def test_ordinary_step_reviewed_as_junction(self):
        for junctions in ([S1, J1, J2], [J1, BEND, J2]):
            with self.subTest(junctions=junctions):
                self.entry["junctions"] = junctions
                self.rejected("every two-inlet junction")


class Ports(ModelCase):
    def test_port_attributes(self):
        for guid in (
            f"{TOILET}/out",
            f"{S1}/in",
            f"{J1}/branch",
            f"{J1}/out",
            f"{S2}/in",
            f"{S3}/out",
            f"{U1}/out",
            f"{U2}/out",
        ):
            port = self.ports[guid]
            for key, values in (
                ("PredefinedType", ("CABLE", "DUCT", "NOTDEFINED", None)),
                ("SystemType", ("SEWAGE", "WASTEWATER", "VENT", "NOTDEFINED", None)),
                ("FlowDirection", ("SOURCEANDSINK", "NOTDEFINED", None)),
            ):
                saved = getattr(port, key)
                for value in values:
                    with self.subTest(port=guid, key=key, value=value):
                        setattr(port, key, value)
                        self.rejected("explicit drainage pipe ports")
                setattr(port, key, saved)
        self.assertEqual(self.traced()[0], 1)

    def test_reversed_directions(self):
        for guid in (f"{S1}/in", f"{BEND}/out", f"{J2}/branch", f"{U1}/out"):
            port = self.ports[guid]
            saved = port.FlowDirection
            with self.subTest(port=guid):
                port.FlowDirection = "SINK" if saved == "SOURCE" else "SOURCE"
                with self.assertRaises(ValueError):
                    trace_path(self.toilet, self.entry, {})
            port.FlowDirection = saved
        self.assertEqual(self.traced()[0], 1)

    def test_reversed_relationships(self):
        for guid in (
            f"{TOILET}/out>{S1}/in",
            f"{S2}/out>{J2}/in",
            f"{U1}/out>{J1}/branch",
        ):
            edge = self.edges[guid]
            with self.subTest(edge=guid):
                edge.RelatingPort, edge.RelatedPort = (
                    edge.RelatedPort,
                    edge.RelatingPort,
                )
                self.rejected("directed source-to-sink")
                edge.RelatingPort, edge.RelatedPort = (
                    edge.RelatedPort,
                    edge.RelatingPort,
                )
        self.assertEqual(self.traced()[0], 1)

    def test_realizing_element(self):
        coupling = self.element("IfcPipeFitting", "coupling", "CONNECTOR")
        for guid in (f"{S1}/out>{J1}/in", f"{U2}/out>{J2}/branch"):
            with self.subTest(edge=guid):
                self.edges[guid].RealizingElement = coupling
                self.rejected("directed source-to-sink")
                self.edges[guid].RealizingElement = None

    def test_duplicate_ownership(self):
        for guid, nested in ((f"{S1}/out", False), (f"{S2}/in", True)):
            for owner in (guid.split("/")[0], MAIN):
                with self.subTest(port=guid, owner=owner):
                    self.items[MAIN] = self.element(
                        "IfcPipeSegment", MAIN, "RIGIDSEGMENT"
                    )
                    rel = self.own(self.ports[guid], self.items[owner], nested)
                    with self.assertRaises(ValueError):
                        trace_path(self.toilet, self.entry, {})
                    self.model.remove(rel)
                    self.model.remove(self.items[MAIN])

    def test_repeated_nesting(self):
        for guid in (f"{TOILET}/out", f"{S1}/in", f"{U1}/out"):
            with self.subTest(port=guid):
                owner = self.items[guid.split("/")[0]]
                rel = self.own(self.ports[guid], owner)
                self.rejected("unique (port owner|drainage port inventory)")
                self.model.remove(rel)

    def test_duplicate_port_identifiers(self):
        self.ports[f"{S2}/in"].GlobalId = f"{S1}/in"
        self.rejected("unique drainage port inventory")

    def test_unowned_ports(self):
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")
        for guid in (f"{S1}/in", f"{U1}/out"):
            with self.subTest(port=guid):
                loose = self.model.create_entity(
                    "IfcDistributionPort",
                    GlobalId="loose",
                    FlowDirection=self.ports[guid].FlowDirection,
                    PredefinedType="PIPE",
                    SystemType="DRAINAGE",
                )
                edge = next(e for e in self.edges.values() if guid in e.GlobalId)
                key = "RelatedPort" if guid.endswith("in") else "RelatingPort"
                setattr(edge, key, loose)
                self.rejected("unique port owner")
                setattr(edge, key, self.ports[guid])
                self.model.remove(loose)

    def test_nested_element(self):
        self.model.create_entity(
            "IfcRelNests",
            GlobalId="nested-valve",
            RelatingObject=self.items[S2],
            RelatedObjects=[self.element("IfcValve", "valve", "CHECK")],
        )
        self.rejected("unique drainage port inventory")

    def test_double_connections(self):
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")
        for source, sink in (
            (self.ports[f"{S1}/out"], self.port(MAIN, "in", "SINK")),
            (self.port(MAIN, "out"), self.ports[f"{BEND}/in"]),
            (self.port(MAIN, "branch"), self.ports[f"{J1}/branch"]),
            (self.ports[f"{U2}/out"], self.port(MAIN, "other", "SINK")),
        ):
            with self.subTest(source=source.GlobalId, sink=sink.GlobalId):
                edge = self.connect(source, sink)
                self.rejected("one connection per drainage port")
                self.model.remove(edge)
        self.assertEqual(self.traced()[0], 1)

    def test_missing_connections(self):
        for guid in list(self.edges):
            with self.subTest(edge=guid):
                edge = self.edges[guid]
                source, sink = edge.RelatingPort, edge.RelatedPort
                self.model.remove(edge)
                self.rejected("one connection per drainage port")
                self.connect(source, sink)
        self.assertEqual(self.traced()[0], 1)


class Inlets(ModelCase):
    def setUp(self):
        super().setUp()
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")

    def test_second_unreviewed_inlet(self):
        for guid in (S1, BEND, S3, J1, J2):
            with self.subTest(element=guid):
                source = self.port(MAIN, f"to-{guid}")
                sink = self.port(guid, "unreviewed", "SINK")
                edge = self.connect(source, sink)
                self.rejected("reviewed inlets and one outlet")
                for item in (edge, *sink.Nests, sink, *source.Nests, source):
                    self.model.remove(item)
        self.assertEqual(self.traced()[0], 1)

    def test_second_outlet(self):
        for guid in (S1, J1, BEND, S3):
            with self.subTest(element=guid):
                source = self.port(guid, "tee")
                self.rejected("reviewed inlets and one outlet")
                for item in (*source.Nests, source):
                    self.model.remove(item)

    def test_junction_without_branch(self):
        self.model.remove(self.edges[f"{U2}/out>{J2}/branch"])
        port = self.ports[f"{J2}/branch"]
        for item in (*port.Nests, port):
            self.model.remove(item)
        self.rejected("reviewed inlets and one outlet")

    def test_branch_from_fitting(self):
        for kind, predefined in (
            ("IfcPipeFitting", "BEND"),
            ("IfcSanitaryTerminal", "WASHHANDBASIN"),
            ("IfcWasteTerminal", "FLOORTRAP"),
        ):
            with self.subTest(kind=kind):
                self.items["fixture"] = self.element(kind, "fixture", predefined)
                edge = self.edges[f"{U1}/out>{J1}/branch"]
                edge.RelatingPort = self.port("fixture", "out")
                self.rejected("outside upstream pipe segment")
                edge.RelatingPort = self.ports[f"{U1}/out"]
                self.model.remove(self.items["fixture"])
                self.ports["fixture/out"].GlobalId = f"spare/{kind}"

    def test_shared_upstream_segment(self):
        self.edges[f"{U2}/out>{J2}/branch"].RelatingPort = self.port(U1, "second")
        self.rejected("outside connection of the same drainage system")

    def test_branch_from_path(self):
        self.edges[f"{U2}/out>{J2}/branch"].RelatingPort = self.port(S1, "second")
        with self.assertRaises(ValueError):
            trace_path(self.toilet, self.entry, {})

    def test_branch_from_toilet(self):
        self.edges[f"{U1}/out>{J1}/branch"].RelatingPort = self.port(TOILET, "second")
        self.rejected("one drainage outlet")

    def test_unsupported_steps(self):
        for predefined in ("TRANSITION", "CONNECTOR", "ENTRY", "USERDEFINED", None):
            with self.subTest(predefined=predefined):
                self.items[BEND].PredefinedType = predefined
                self.rejected("unsupported drainage path step")
        self.items[BEND].PredefinedType = "JUNCTION"
        self.rejected("reviewed inlets and one outlet")

    def test_unsupported_classes(self):
        for kind, predefined in (
            ("IfcValve", "CHECK"),
            ("IfcInterceptor", "GREASE"),
            ("IfcWasteTerminal", "FLOORTRAP"),
            ("IfcTank", "STORAGE"),
        ):
            with self.subTest(kind=kind):
                other = self.element(kind, "other", predefined)
                moved = []
                for name in ("in", "out"):
                    port = self.ports[f"{BEND}/{name}"]
                    moved.append(port)
                    for rel in port.Nests:
                        rel.RelatingObject = other
                self.entry["path"] = [S1, J1, "other", S2, J2, S3]
                self.rejected("unsupported drainage path step")
                for port in moved:
                    for rel in port.Nests:
                        rel.RelatingObject = self.items[BEND]
                self.model.remove(other)


class Cycles(ModelCase):
    def test_outlet_returns_to_path(self):
        for guid in (S1, BEND, J1):
            with self.subTest(element=guid):
                sink = self.port(guid, "return", "SINK")
                edge = self.connect(self.ports[f"{S3}/out"], sink)
                self.rejected("reviewed inlets and one outlet")
                for item in (edge, *sink.Nests, sink):
                    self.model.remove(item)

    def test_outlet_returns_to_toilet(self):
        self.connect(self.ports[f"{S3}/out"], self.port(TOILET, "return", "SINK"))
        self.rejected("no inlet on the toilet")

    def test_outlet_returns_upstream(self):
        for guid in (U1, U2):
            with self.subTest(element=guid):
                sink = self.port(guid, "return", "SINK", nested=guid != U2)
                edge = self.connect(self.ports[f"{S3}/out"], sink)
                self.rejected("outside connection of the same drainage system")
                self.model.remove(edge)

    def test_outlet_wrong_direction(self):
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")
        self.connect(self.port(MAIN, "out"), self.ports[f"{S3}/out"])
        self.rejected("directed source-to-sink")

    def test_outlet_other_medium(self):
        self.items[MAIN] = self.element("IfcPipeSegment", MAIN, "RIGIDSEGMENT")
        sink = self.port(MAIN, "in", "SINK", SystemType="STORMWATER")
        self.connect(self.ports[f"{S3}/out"], sink)
        self.rejected("explicit drainage pipe ports")

    def test_loop_through_listed_nodes(self):
        self.model.remove(self.edges[f"{S2}/out>{J2}/in"])
        self.model.remove(self.edges[f"{U1}/out>{J1}/branch"])
        self.connect(self.ports[f"{S2}/out"], self.ports[f"{J1}/branch"])
        self.entry.update(path=[S1, J1, BEND, S2], junctions=[J1])
        self.rejected("outside connection of the same drainage system")


if __name__ == "__main__":
    unittest.main()
