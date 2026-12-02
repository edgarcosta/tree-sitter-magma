const assert = require("node:assert");
const { readFileSync } = require("node:fs");
const path = require("node:path");
const { test } = require("node:test");

const Parser = require("tree-sitter");

test("can parse Magma with the packaged grammar and scanner", () => {
  const parser = new Parser();
  parser.setLanguage(require("."));
  const tree = parser.parse("R<x> := PolynomialRing(Rationals());\ny := 0.5;\n");
  assert.equal(tree.rootNode.hasError, false);
  assert.match(tree.rootNode.toString(), /\(real\)/);
});

test("textobjects capture function and procedure parameters", () => {
  const parser = new Parser();
  const language = require(".");
  parser.setLanguage(language);
  const tree = parser.parse(`
function f(x, ... : D := 1) return x; end function;
procedure p(~x, y, ... : D := 1) end procedure;
g := function(a, b) return a; end function;
h := procedure(~c, d) end procedure;
intrinsic I(~x::RngIntElt, y::RngIntElt : D := 1) {} end intrinsic;
`);
  assert.equal(tree.rootNode.hasError, false);
  const query = new Parser.Query(language, readFileSync(
    path.join(__dirname, "../../queries/textobjects.scm"), "utf8",
  ));
  const parameters = query.captures(tree.rootNode)
    .filter(({ name }) => name === "parameter.inner")
    .map(({ node }) => node.text);
  assert.deepEqual(parameters, ["x", "...", "~x", "y", "...", "a", "b", "~c", "d"]);
});
