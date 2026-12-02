from unittest import TestCase

import tree_sitter
import tree_sitter_magma


class TestLanguage(TestCase):
    def test_can_parse_with_external_scanner(self):
        language = tree_sitter.Language(tree_sitter_magma.language())
        parser = tree_sitter.Parser(language)
        tree = parser.parse(b"R<x> := PolynomialRing(Rationals());\ny := 0.5;\n")
        self.assertFalse(tree.root_node.has_error)
        self.assertIn("(real)", str(tree.root_node))

    def test_continued_identifiers_keep_source_ranges(self):
        language = tree_sitter.Language(tree_sitter_magma.language())
        parser = tree_sitter.Parser(language)
        source = b"fo\\\n  o := 1;\n'fo\\\n o' := 2;\n"
        tree = parser.parse(source)
        self.assertFalse(tree.root_node.has_error)
        name = tree.root_node.named_child(0).child_by_field_name("left")
        self.assertEqual(name.type, "identifier")
        self.assertEqual(name.text, b"fo\\\n  o")
        self.assertEqual((name.start_byte, name.end_byte), (0, 7))
        self.assertEqual((name.start_point, name.end_point), ((0, 0), (1, 3)))
        self.assertEqual(name.named_child_count, 0)
        quoted = tree.root_node.named_child(1).child_by_field_name("left")
        self.assertEqual(quoted.text, b"'fo\\\n o'")

    def test_identifier_continuation_boundaries(self):
        language = tree_sitter.Language(tree_sitter_magma.language())
        parser = tree_sitter.Parser(language)
        for source in (
            b"fo\\\nr := 1;",
            b"re\\\nturn := 1;",
            b"fo\\ \no := 1;",
            b"fo\\\n\no := 1;",
            b"fo\\\n// comment\no := 1;",
            b"fo\\\r\no := 1;",
        ):
            with self.subTest(source=source):
                self.assertTrue(parser.parse(source).root_node.has_error)
        for source in (b"x := 1 +\\\r\n2;", b"foo\\\n:= 1;"):
            with self.subTest(source=source):
                tree = parser.parse(source)
                self.assertFalse(tree.root_node.has_error)
                name = tree.root_node.named_child(0).child_by_field_name("left")
                self.assertNotIn(b"\\", name.text)
