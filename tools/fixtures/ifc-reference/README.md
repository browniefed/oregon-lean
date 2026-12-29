# IFC4 export regression samples

© buildingSMART International Ltd. [Creative Commons Attribution 4.0 International](https://creativecommons.org/licenses/by/4.0/).
The two unmodified files come from the [Simple-Scene IFC4 ADD2 TC1 dataset](https://github.com/buildingSMART/Certification-datasets/tree/5030f652e85d3e679b392fcb38bfa3328d6d9f79/IFC%204.0.2.1%20%28IFC%204%20ADD2%20TC1%29/Simple-Scene)
at commit [5030f652](https://github.com/buildingSMART/Certification-datasets/blob/5030f652e85d3e679b392fcb38bfa3328d6d9f79/LICENSE).
These SketchUp exports test extraction only. They carry no Oregon project
context and do not count toward decision coverage.

| Original file | SHA-256 |
| --- | --- |
| Building-Architecture.ifc | `8790a1e193e82b8e7e7f337ec2633cd40f2120590317a1443503a25b079e2e80` |
| Building-Hvac.ifc | `2c17ecad2b0fbd3335420ee42ba48963b5a395294e86bcdcfc786ee559f9a344` |

### Duct diagnostics

Run `python tools/duct_profile_ifc.py MODEL.ifc DUCT_GLOBAL_ID ERROR_UM`
in the IFC environment. Supply the absolute uncertainty of a dimension.
The reader measures the modeled solid envelope of one rectangular segment.
It reports sorted dimensions and file-local system STEP identifiers.
A length requires ports on both end-face centers of exactly one axis.
A branch tap alone cannot establish the run direction. No duct insulation,
flow or nominal size is inferred.

The buildingSMART duct is a hollow faceted tube and exercises rejection
by the rectangular reader. For positive real-export regression, set
`IFC_DUCT_SAMPLE` to the local path of
[DigitalHub FM_LFT_DigitalHub_v1.ifc](https://github.com/RWTH-E3D/DigitalHub/blob/36565d52/Version_1/FM_LFT_DigitalHub_v1.ifc)
(SHA-256 `8647e24ea0c0e2f4188fad6222662c1004de55978f9a0d0e1190445e149dbd6c`).
Run `python tools/test_duct_profile_ifc.py` to exercise all 594 ducts.
The rectangular profile was verified for 434. Review the other 160 separately.

### Faceted hollow duct

```sh
python tools/round_duct_ifc.py tools/fixtures/ifc-reference/Building-Hvac.ifc \
  '38WbwIGD90nB_3T2BTU5Ed' 0
```

This example uses zero added survey error to isolate model precision.
The mesh has twelve sides. It measures 200 mm across the outside corners
and about 193.186 mm between opposite outside faces. The reader reports
both measurements, the corresponding inside spans and the axial extent
of this body. The nominal diameter, flow area of any intended circular
section, total duct run and legal applicability require separate evidence.
