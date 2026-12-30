use editor_core::{
    highlight::{Highlight, OverlayHighlights},
    Rope,
};
use language::{tags::TagKind, Loader, Syntax};

fn loader() -> Loader {
    language::loader::default_lang_loader(loader::syntax::Resources::default())
}

fn parse(text: &Rope, loader: &Loader) -> Syntax {
    let language = loader.language_for_name("blood").unwrap();
    let syntax = Syntax::new(text.slice(..), language, loader).unwrap();
    let mut nodes = vec![syntax.tree().root_node()];
    while let Some(node) = nodes.pop() {
        assert!(
            node.kind() != "ERROR" && !node.is_missing(),
            "invalid Blood fixture at {node:?}"
        );
        nodes.extend(node.children());
    }
    syntax
}

#[test]
fn tags_include_named_and_raw_definitions() {
    let loader = loader();
    for (source, kind, name) in [
        ("namespace example", TagKind::Module, "example"),
        ("fn normal() {}", TagKind::Function, "normal"),
        ("fn r#type() {}", TagKind::Function, "r#type"),
        ("struct Point {}", TagKind::Struct, "Point"),
        ("struct r#type {}", TagKind::Struct, "r#type"),
        ("enum Choice {}", TagKind::Enum, "Choice"),
        ("enum r#type {}", TagKind::Enum, "r#type"),
        ("trait Display {}", TagKind::Interface, "Display"),
        ("trait r#type {}", TagKind::Interface, "r#type"),
        ("service Store {}", TagKind::Interface, "Store"),
        ("service r#type {}", TagKind::Interface, "r#type"),
        ("type Alias = i32", TagKind::Type, "Alias"),
        ("type r#type = i32", TagKind::Type, "r#type"),
        ("const LIMIT: i32 = 1", TagKind::Constant, "LIMIT"),
        ("const r#type: i32 = 1", TagKind::Constant, "r#type"),
        ("layer Live = {}", TagKind::Class, "Live"),
        ("layer r#type = {}", TagKind::Class, "r#type"),
        ("bundle All = {}", TagKind::Module, "All"),
        ("bundle r#type = {}", TagKind::Module, "r#type"),
        ("test \"works\" {}", TagKind::Function, "\"works\""),
    ] {
        let text = Rope::from_str(source);
        let syntax = parse(&text, &loader);
        let tags: Vec<_> = language::tags::tags(&syntax, &loader, text.slice(..), None)
            .map(|tag| (tag.kind, tag.name))
            .collect();
        assert_eq!(tags, [(kind, name.to_string())], "{source}");
    }

    let source = "struct Point { x: i32, r#type: i32 }";
    let text = Rope::from_str(source);
    let syntax = parse(&text, &loader);
    let tags: Vec<_> = language::tags::tags(&syntax, &loader, text.slice(..), None)
        .map(|tag| (tag.kind, tag.name))
        .collect();
    assert_eq!(
        tags,
        [
            (TagKind::Struct, "Point".to_string()),
            (TagKind::Field, "x".to_string()),
            (TagKind::Field, "r#type".to_string()),
        ]
    );
}

#[test]
fn function_and_test_textobjects_include_their_bodies() {
    let loader = loader();
    let language = loader.language_for_name("blood").unwrap();
    let source = "fn declared();\nfn run() { let f = |x| x + 1 }\ntest \"case\" { run() }";
    let text = Rope::from_str(source);
    let syntax = parse(&text, &loader);
    let query = loader.textobject_query(language).unwrap();
    for (capture, expected) in [
        (
            "function.around",
            vec![
                "fn declared();",
                "fn run() { let f = |x| x + 1 }",
                "|x| x + 1",
            ],
        ),
        ("function.inside", vec!["{ let f = |x| x + 1 }", "x + 1"]),
        ("test.around", vec!["test \"case\" { run() }"]),
        ("test.inside", vec!["{ run() }"]),
    ] {
        let spans: Vec<_> = query
            .capture_nodes(capture, &syntax.tree().root_node(), text.slice(..))
            .unwrap()
            .map(|node| &source[node.byte_range()])
            .collect();
        assert_eq!(spans, expected, "{capture}");
    }
}

#[test]
fn parameter_textobjects_cover_declarations_and_calls() {
    let loader = loader();
    let language = loader.language_for_name("blood").unwrap();
    for (source, inside, around) in [
        (
            "fn pair<T, U>(a: T, b: U) {}",
            vec!["T", "U", "a: T", "b: U"],
            vec!["T,", "U", "a: T,", "b: U"],
        ),
        ("fn main() { call(1, 2) }", vec!["1", "2"], vec!["1,", "2"]),
        (
            "fn main() { call::<i32>(1, 2) }",
            vec!["1", "2"],
            vec!["1,", "2"],
        ),
    ] {
        let text = Rope::from_str(source);
        let syntax = parse(&text, &loader);
        let query = loader.textobject_query(language).unwrap();
        for (capture, expected) in [("parameter.inside", inside), ("parameter.around", around)] {
            let spans: Vec<_> = query
                .capture_nodes(capture, &syntax.tree().root_node(), text.slice(..))
                .unwrap()
                .map(|node| &source[node.byte_range()])
                .collect();
            assert_eq!(spans, expected, "{source}: {capture}");
        }
    }
}

#[test]
fn rainbow_brackets_follow_depth_and_ignore_comparisons() {
    let loader = loader();
    let mut source = String::new();
    let mut expected = Vec::new();
    for (part, depth) in [
        ("impl Trait", None),
        ("<", Some(1)),
        ("i32", None),
        (">", Some(1)),
        (" for Point ", None),
        ("{", Some(0)),
        ("}", Some(0)),
        ("\nfn run", None),
        ("<", Some(0)),
        ("T", None),
        (">", Some(0)),
        ("(", Some(0)),
        ("x: Vec", None),
        ("<", Some(1)),
        ("Vec", None),
        ("<", Some(2)),
        ("i32", None),
        (">", Some(2)),
        (">", Some(1)),
        (")", Some(0)),
        (" ", None),
        ("{", Some(0)),
        ("\n    let values = ", None),
        ("[", Some(1)),
        ("call", None),
        ("(", Some(2)),
        ("[", Some(3)),
        ("1", None),
        ("]", Some(3)),
        (")", Some(2)),
        ("]", Some(1)),
        (";\n    call::", None),
        ("<", Some(2)),
        ("Vec", None),
        ("<", Some(3)),
        ("i32", None),
        (">", Some(3)),
        (">", Some(2)),
        ("(", Some(1)),
        ("[", Some(2)),
        ("1", None),
        ("]", Some(2)),
        (")", Some(1)),
        (
            ";\n    let smaller = 1 < 2;\n    let bigger = 3 > 2;\n",
            None,
        ),
        ("}", Some(0)),
    ] {
        let start = source.len();
        source.push_str(part);
        if let Some(depth) = depth {
            expected.push((Highlight::new(depth), start..source.len()));
        }
    }
    let text = Rope::from_str(&source);
    let syntax = parse(&text, &loader);
    let OverlayHighlights::Heterogenous { highlights } = syntax.rainbow_highlights(
        text.slice(..),
        6,
        &loader,
        std::iter::once(0..text.len() as u32),
    ) else {
        panic!("rainbow brackets use individual highlights");
    };
    assert_eq!(highlights, expected);
}
