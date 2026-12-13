import Lean
open Lean Elab Term

/-!
# Quoted words as characters

`lines! ["(a) The ...", "(b) Each ..."]` is the list of the characters of each string literal,
`[['(', 'a', ')', ' ', 'T', ...], ...]`, written as the string literals so that the words read as words. The kernel
reads characters (`Words.lean`) and decodes a string only through its UTF-8 bytes, slowly for a long text; the
elaborator decodes the literal once, here. `#print` on a definition made with it shows the characters.
-/

namespace UsLaw

/-- The term `[Char.ofNat n₁, Char.ofNat n₂, ...]` of the characters of `s` (as a character literal elaborates). -/
def charsExpr (s : String) : Expr :=
  s.toList.foldr (fun c acc => mkApp3 (mkConst ``List.cons [Level.zero]) (mkConst ``Char)
      (mkApp (mkConst ``Char.ofNat) (mkRawNatLit c.toNat)) acc)
    (mkApp (mkConst ``List.nil [Level.zero]) (mkConst ``Char))

/-- `chars! "one"`: the list of the characters of the string literal. -/
syntax (name := charsLit) "chars! " str : term

@[term_elab charsLit] def elabChars : TermElab := fun stx _ => do
  match stx with
  | `(chars! $s:str) => return charsExpr s.getString
  | _ => throwUnsupportedSyntax

/-- `lines! ["one", "two"]`: the list of the characters of each string literal. -/
syntax (name := linesLit) "lines! " "[" str,* "]" : term

@[term_elab linesLit] def elabLines : TermElab := fun stx _ => do
  match stx with
  | `(lines! [$ss:str,*]) =>
    let lc := mkApp (mkConst ``List [Level.zero]) (mkConst ``Char)
    return ss.getElems.foldr (fun s acc => mkApp3 (mkConst ``List.cons [Level.zero]) lc (charsExpr s.getString) acc)
      (mkApp (mkConst ``List.nil [Level.zero]) lc)
  | _ => throwUnsupportedSyntax

end UsLaw
