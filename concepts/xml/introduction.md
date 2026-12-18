# Introduction

XML is a format for documents and data, made of nested *elements* such as `<title>Dune</title>`, with *attributes* such as `id="b1"`.
Ballerina has XML built into the language: there is an `xml` type, XML templates, and operators to navigate XML.

## XML templates

An XML value is written with `xml` and a backtick template, and the compiler checks that it is well-formed:

```ballerina
xml book = xml `<book id="b1"><title>Dune</title><year>1965</year></book>`;
```

`${...}` inserts a value, as in a string template from the [String Templates concept][concept-string-templates]: a string is inserted as text, with characters such as `&` escaped.

```ballerina
string name = "Dune & Co";
xml title = xml `<title>${name}</title>`; // => <title>Dune &amp; Co</title>
```

## Sequences

An `xml` value is a *sequence* of items: elements, text, comments, and processing instructions, which are instructions for other programs, such as `<?xml-stylesheet href="s.css"?>`.
A single element is a sequence of one item, and the children of an element are a sequence too.
`+` joins two sequences, and `length()` counts the items.

## Navigation

These operators select parts of an XML value:

- `x/<title>` gives the children of each element in `x` that are elements named `title`;
- `x/*` gives all the children of each element in `x`;
- `x/**/<price>` gives all the descendants named `price`, at any depth.

```ballerina
book/<title> // => <title>Dune</title>
```

A selection that matches nothing gives an empty sequence.

`data()` gives the text inside an XML value, as a `string`:

```ballerina
(book/<title>).data() // => "Dune"
```

Attributes are read with a dot.
Since an attribute may be missing, the result is a `string|error`, so use `check`, from the [Errors concept][concept-errors]:

```ballerina
string id = check book.id; // => "b1"
```

## Queries

A query expression, from the [Query Expressions concept][concept-query-expressions], goes through the items of a sequence:

```ballerina
xml library = xml `<library><book><title>A</title></book><book><title>B</title></book></library>`;
string[] titles = from xml b in library/<book>
    select (b/<title>).data(); // => ["A", "B"]
```

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates

