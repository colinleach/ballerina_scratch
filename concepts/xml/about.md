# About

[XML][wiki-xml] is a format for documents and data, made of nested *elements* such as `<title>Dune</title>`, with *attributes* such as `id="b1"`.
It is older than JSON, from the [JSON concept][concept-json], and still common in configuration files, office documents, and enterprise web services such as those that use SOAP.

Ballerina has XML built into the language, as it has JSON: there is an `xml` type, XML templates, and operators to navigate and query XML.
The [XML data model][ref-bbe-xml-data-model], [XML templates][ref-bbe-xml-templates], [XML navigation][ref-bbe-xml-navigation] and [XML access][ref-bbe-xml-access] examples give a short tour.

## XML values are sequences

An `xml` value is a *sequence* of zero or more items, each of which is one of:

- an element, `xml:Element`, such as `<title>Dune</title>`;
- text, `xml:Text`, such as `Dune`;
- a comment, `xml:Comment`, such as `<!-- note -->`;
- a processing instruction, `xml:ProcessingInstruction`, such as `<?xml-stylesheet href="s.css"?>`.

A single element is a sequence of one item, and the children of an element are a sequence too.
This is why most operations work the same way on one element and on many.

## XML templates

An XML value is written with `xml` and a backtick template, like a string template from the [String Templates concept][concept-string-templates]:

```ballerina
xml book = xml `<book id="b1" lang="en"><title>Dune</title><year>1965</year></book>`;
```

The compiler checks that it is well-formed XML.

`${...}` inserts a value.
A string is inserted as text, with special characters escaped, and an `xml` value is inserted as XML:

```ballerina
string name = "Dune & Co";
xml title = xml `<title>${name}</title>`; // => <title>Dune &amp; Co</title>
```

`+` joins two sequences into one:

```ballerina
xml both = xml `<a/>` + xml `<b/>`;
both.length() // => 2
```

Note that ``` xml `` ``` is not empty: it is a sequence of one empty text item, whose `length()` is 1.
`xml:concat()`, with no arguments, gives an empty sequence.

`xml:fromString` parses XML text that arrives while the program runs, and returns an error, from the [Errors concept][concept-errors], if the text is not well-formed:

```ballerina
xml parsed = check xml:fromString("<p>parsed</p>");
```

## Navigation

A family of operators selects parts of an XML value:

| Expression | Selects |
| ---------- | ------- |
| `x/<title>` | the children of each element in `x` that are elements named `title` |
| `x/<title\|author>` | the children named `title` or `author` |
| `x/*` | all the children of each element in `x` |
| `x/<*>` | all the children of each element that are elements |
| `x/**/<price>` | all the descendants named `price`, at any depth |
| `x.<book>` | the items of `x` itself that are elements named `book` |
| `x[1]` | the item of `x` at index 1 |

```ballerina
book/<title>                // => <title>Dune</title>
library/<book>/<title>      // => <title>A</title><title>B</title>
library/**/<price>          // => <price>10</price><price>25</price>
```

`x/<book>` looks *inside* the elements of `x`, while `x.<book>` filters `x` itself: for a sequence `` xml `<a/><b/>` ``, `x/<b>` is empty, but `x.<b>` is `<b/>`.

A selection that matches nothing gives an empty sequence, not an error.

## Text content

`data()` gives the text inside an XML value, as a `string`, joining the text of every item and its descendants:

```ballerina
(book/<title>).data() // => "Dune"
```

An empty sequence gives `""`.
The parentheses are needed: without them, `book/<title>.data()` is a compile error, `incompatible types`.

## Attributes

An attribute is read with a dot, as a field of a JSON object is:

```ballerina
string id = check book.id; // => "b1"
```

The result is `string|error`, since the attribute may be missing, or the value may not be an element.
`book?.missing` gives nil instead of an error for a missing attribute.

For an `xml:Element`, `getAttributes()` gives all of them as a map, as in the [Maps concept][concept-maps]:

```ballerina
if book is xml:Element {
    book.getName()       // => "book"
    book.getAttributes() // => {"id":"b1","lang":"en"}
}
```

## Iterating and querying

`foreach`, from the [Loops concept][concept-loops], goes through the items of a sequence, and so does a query expression, from the [Query Expressions concept][concept-query-expressions]:

```ballerina
string[] titles = from xml b in library/<book>
    select (b/<title>).data(); // => ["A", "B"]
```

A query that selects `xml` values builds a new XML sequence, which can be inserted into a template:

```ballerina
string[] names = ["Ann", "Bo"];
xml items = from string n in names
    select xml `<li>${n}</li>`;
xml list = xml `<ul>${items}</ul>`; // => <ul><li>Ann</li><li>Bo</li></ul>
```

## Item types

`xml:Element`, `xml:Text`, `xml:Comment` and `xml:ProcessingInstruction` are subtypes of `xml`, and `is` tells them apart, as in the [Union Types concept][concept-union-types].
An `xml:Element` has methods such as `getName()`, `getChildren()` and `setChildren()`, which changes the element in place.
`elements()` keeps only the elements of a sequence, dropping text and comments.

## Comparing and converting

`==` compares XML values by their content.
`toString()` gives the XML text of a value.

The `ballerina/data.xmldata` module, which comes with Ballerina, converts between XML and records, as `cloneWithType` does for JSON; the [XML to record conversion][ref-bbe-xml-to-record] example shows it.
XML namespaces, such as `<ns:book xmlns:ns="...">`, are covered by the [XML namespaces][ref-bbe-xml-namespaces] example.

[concept-errors]: https://exercism.org/tracks/ballerina/concepts/errors
[concept-json]: https://exercism.org/tracks/ballerina/concepts/json
[concept-loops]: https://exercism.org/tracks/ballerina/concepts/loops
[concept-maps]: https://exercism.org/tracks/ballerina/concepts/maps
[concept-query-expressions]: https://exercism.org/tracks/ballerina/concepts/query-expressions
[concept-string-templates]: https://exercism.org/tracks/ballerina/concepts/string-templates
[concept-union-types]: https://exercism.org/tracks/ballerina/concepts/union-types
[ref-bbe-xml-access]: https://ballerina.io/learn/by-example/xml-access/
[ref-bbe-xml-data-model]: https://ballerina.io/learn/by-example/xml-data-model/
[ref-bbe-xml-namespaces]: https://ballerina.io/learn/by-example/xml-namespaces/
[ref-bbe-xml-navigation]: https://ballerina.io/learn/by-example/xml-navigation/
[ref-bbe-xml-templates]: https://ballerina.io/learn/by-example/xml-templates/
[ref-bbe-xml-to-record]: https://ballerina.io/learn/by-example/xml-to-record-conversion/
[wiki-xml]: https://en.wikipedia.org/wiki/XML
