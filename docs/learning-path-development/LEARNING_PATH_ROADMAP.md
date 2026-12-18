# Ballerina Track Learning Path Roadmap

This document is the plan for the Ballerina track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
- **Ballerina 2201.13, offline**: everything must run with `bal test --offline` on distribution 2201.13.3, with no network, using only the modules bundled with the distribution (such as `ballerina/random` and `ballerina/time`).
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.
  Julia and R come first; Go, Java and C# where Ballerina's features are closer to theirs.
- **Stubs compile**: every function the tests call is declared in the stub, with a `panic` placeholder, so that a student can do the tasks one at a time.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`conditionals` versus `numbers` (decided, 2026-12-17)**: the syllabus starts in a single line, `basics`, `booleans`, `numbers`, then `conditionals`, as on the Fortran track, so that `cars-assemble` can use real arithmetic.
  The `numbers` exercise cannot use any branching.
- **Network features (decided, 2026-12-17)**: services, listeners and clients are left out of the syllabus.
  They test badly without a network, and the track's practice exercises already cover them.
- **Concurrency (deferred)**: workers, `start` and `wait`, futures, `lock` and `isolated` are left out for now.
  They could come back as one or two concepts after `objects`, if a story can be tested reliably.
  The syllabus review (2026-12-18) named concurrency, and services and clients, as the biggest gaps, since two of the track's six key features depend on them; it also found that `do { } on fail` and printing with `io:println` are taught nowhere.
  Adding any of these is a job for `syllabus-design`.
- **`xml` (decided, 2026-12-17)**: docs only, since few students will need it and no existing story fits.
- **`decimal` (decided, 2026-12-17)**: its own concept, after `loops`, rather than part of `numbers`, so that `numbers` stays at `int` and `float`.
- **`query-expressions` (decided, 2026-12-17)**: split in two, since one exercise could not practise all of it: `query-expressions` keeps `from`, `where`, `let` and `select`, and `query-aggregation` takes `order by`, `limit`, `collect`, `group by` and `do`.
- **`higher-order-functions` (decided, 2026-12-17)**: *Cheese Club*, as on the Julia and Scheme tracks, rather than Go's *Expenses*, which needs records.
- **Types in stubs (decided per exercise)**: a test that builds a record, or calls a method, does not compile unless the stub already declares the type.
  But writing the type is much of what `records`, `objects` and `object-types` teach.
  Each exercise's choice is in its **Note** below and its `.meta/design.md`: for example, `need-for-speed` declares empty records that the tests fill with `cloneWithType`, `jedliks-toys` declares the class without fields, and `githup-api` has the student complete a record.
- **`json` story (decided, 2026-12-17)**: *GitHup API*, from Elm, the only JSON concept exercise on any track.
- **Test results (deferred)**: the test runner reports only pass or fail with a message (version 1 of the interface), so the website cannot show tests under their tasks.
  Concept exercises work with this, but launching them is better after the runner supports version 3.
  A run of the real runner in Docker (2026-12-18) is described in `STATUS.md`, in this directory.

Streams, `transaction`, annotations, configurable variables and the many kinds of binding pattern are left out, or covered only in the `about.md` of a related concept.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: `public function` definitions with typed parameters and a `returns` type, `return`, the `int` type, local variable declarations, module-level `const` declarations, `+`, `-` and `*`, calling a function, `//` comments, statements ending in `;` and blocks in braces, and camelCase naming.
  `about.md` also covers `import`, modules and `var`.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.
- **Note**: The introduction explains the stub's `panic` placeholder in a sentence, as the line to replace; `errors` teaches `panic` properly.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: The `boolean` type, `true` and `false`, `&&`, `||` and `!`, short-circuit evaluation, and precedence.
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from boolean flags.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `int` (64-bit) and `float` (IEEE double precision), their literals, `+`, `-`, `*`, `/` and `%`, integer division truncating towards zero and `%` taking the sign of the dividend, mixing `int` and `float` (only `*`, `/` and `%` accept an `int` operand with a `float`), conversion with `<float>` and `<int>` (which rounds halves to even), `float:floor`, `float:ceiling` and `float:round`, calling a library function as a method, `abs`, `min` and `max`, and overflow and division by zero panicking, while `float` division by zero gives infinity or NaN.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftovers.
- **Note**: The exercise must not need `if` or comparisons, since `conditionals` is not one of its prerequisites.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: The comparison operators `==`, `!=`, `<`, `>`, `<=` and `>=`, `if`, `else if` and `else`, and the conditional expression `condition ? a : b`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: String literals and escapes, `+` for concatenation, calling library functions as methods, as in `s.length()`, `substring`, `startsWith` and `endsWith`, `includes`, `trim`, `toUpperAscii` and `toLowerAscii`, comparing strings with `==` and `<`, indexing a string, converting a value to a string with `toString()`, and `int:fromString`.
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`, adapted as on the Scheme track): extract the level and message from log lines, and reformat them.
- **Note**: `indexOf` returns `int?`, and `int:fromString` returns `int|error`, which `nil` and `errors` teach.
  The exercise avoids both: the level is found by comparing the start of the line with each level, and the message by its position, as on the Scheme track; `about.md` mentions them.

### `arrays` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: Array types such as `int[]`, array literals, indexing from 0, `length()`, `push`, `pop`, `shift`, `unshift` and `remove`, `slice`, fixed-length arrays such as `int[3]`, reading an index out of range panicking (while assigning beyond the end grows the array with filler values), discarding a result with `_ =`, and arrays being shared, not copied, on assignment.
  `about.md` also covers `==` comparing contents and `===` comparing identity, and nested arrays.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`): manipulate a stack of cards held in an array.

### `loops` ✅

- **Prerequisites**: `arrays`
- **Teaches**: `foreach` over an array, integer ranges `a ..< b` and `a ... b`, `while`, `break`, `continue` and `return` inside a loop, the loop variable being final, and compound assignment such as `+=` (there is no `%=`, `++` or C-style `for`).
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `go/bird-watcher`, plus `hasDayWithoutBirds` from the JavaScript and C# versions): total and query daily bird counts, find a day without birds, and fix a counting mistake.

### `match` ✅

- **Prerequisites**: `strings`
- **Teaches**: The `match` statement with constant patterns, alternatives with `|`, the wildcard `_`, `var` binding patterns and match guards with `if`, clauses tried in order with no fall-through, and `match` being a statement, not an expression.
  `about.md` mentions matching on structure with binding patterns.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.

### `nil` ✅

- **Prerequisites**: `strings`, `loops`
- **Teaches**: The value `()` and its type, optional types such as `string?` and `int?[]`, testing with `is ()` or `== ()` and narrowing the type in each branch, the Elvis operator `?:`, functions that return nothing, and library functions that return `T?`, such as `indexOf`.
  `about.md` also covers nil lifting, and how nil is printed.
- **Concept Exercise**: *Name Badges* (`name-badges`, existing story, from `julia/name-badges`, with `print_name_badge` renamed `nameBadge`): make badges for employees with missing IDs or departments, and total some salaries.

### `records` ✅

- **Prerequisites**: `nil`
- **Teaches**: Record type definitions with `type`, closed records `record {| |}` and open records `record { }`, record literals, field access and update, optional fields `field?` (read with `.` as an optional type, and `?.` when the record itself may be nil), default field values, `public type` for types used outside the module, the field shorthand `{x, y}`, records being shared, not copied, and `==` comparing records by their fields.
- **Concept Exercise**: *Need for Speed* (`need-for-speed`, existing story, from `go/need-for-speed`): create a remote-controlled car and a track, drive the car, and check whether it can finish.

### `union-types` ✅

- **Prerequisites**: `records`
- **Teaches**: Union types such as `int|string`, the `is` test and narrowing, type definitions of unions, singleton types such as `"on"|"off"`, `T?` as the union `T|()`, `anydata`, and library functions returning unions such as `int|error` from `int:fromString`, narrowed with `is`.
  `about.md` also covers `any` and `anydata`, and structural typing.
- **Concept Exercise**: *Sorting Room* (`sorting-room`, existing story, from `go/sorting-room`, adapted): describe numbers, boxes of numbers and anything else, by the type of each value; Go's two same-shaped fancy boxes become one whose string may not hold a number.

### `errors` ✅

- **Prerequisites**: `union-types`
- **Teaches**: The `error` type, creating errors with `error("message")`, `message()`, returning `T|error`, testing with `is error`, `check`, error details and distinct error types, and `panic` and `trap`, with when to use each.
- **Concept Exercise**: *Factory Sensors* (`factory-sensors`, existing story, from `julia/factory-sensors`): check sensor readings, return errors of distinct types with details, collect the problems into a `MachineError` (in place of Julia's logs), and read a reading from text with `check`.

### `tuples` ✅

- **Prerequisites**: `strings`, `arrays`
- **Teaches**: Tuple types such as `[string, int]`, tuple literals and indexing, returning several values in a tuple, and destructuring with list binding patterns, as in `var [x, y] = t;`.
  `about.md` also covers rest types in tuples.
- **Concept Exercise**: *Tisbury Treasure Hunt* (`tisbury-treasure-hunt`, existing story, from `julia/tisbury-treasure-hunt`): extract, format, match and combine treasure coordinates, with coordinates as tuples of one-character strings, such as `["2", "A"]`; `createRecord` may assume that the coordinates match, since an empty-tuple result would need union types.

### `maps` ✅

- **Prerequisites**: `nil`, `tuples`
- **Teaches**: Map types such as `map<int>`, mapping literals, `m[key]` returning `T?`, `get` panicking for a missing key, `hasKey`, assignment to add or update, `remove` and `removeIfHasKey`, `keys()`, `length()`, and `foreach` over values and over `entries()`.
- **Concept Exercise**: *Inventory Management* (`inventory-management`, existing story, from `julia/inventory-management`): build and update an inventory of items from arrays, and list the available items as `[string, int]` tuples in the map's order (Julia sorts them, but `sorting` is not a prerequisite).

### `string-templates` ✅

- **Prerequisites**: `strings`
- **Teaches**: String templates `` string `...${expr}...` ``, which values can be interpolated, `float`'s `toFixedString`, and `padStart`, `padEnd` and `padZero`.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions with formatted strings; no task needs `padStart` or `padEnd`.

### `code-points` ✅

- **Prerequisites**: `strings`, `loops`
- **Teaches**: Characters as strings of length 1 (`string:Char`), `foreach` over a string, `toCodePointInt` and `string:fromCodePointInt`, `toCodePointInts` and `string:fromCodePointInts`, and classifying characters by code point.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character; the instructions give the code point ranges, since Ballerina has no `isdigit` or Unicode case conversion, and capitals are lowercased by adding 32 to the code point.
- **Note**: Ballerina has no character type, so this concept replaces the `chars` concept of other tracks.
  `string:fromCodePointInt` returns `string:Char|error`, and `errors` is not a prerequisite, so the introduction explains `checkpanic` in a sentence.

### `function-parameters` ✅

- **Prerequisites**: `tuples`, `loops`
- **Teaches**: Default parameter values, named arguments, rest parameters such as `int... values`, and passing an array as rest arguments with `...`.
  `about.md` also covers included record parameters.
- **Concept Exercise**: *Lasagna Master* (`lasagna-master`, existing story, from `go/lasagna-master`): estimate preparation time, quantities and scaling for a recipe; `preparationTime` has a default average time, and `quantities` takes its layers as a rest parameter, as in Swift's version.
- **Note**: `loops` was added to the prerequisites, since counting layers and scaling amounts need loops.
  The stub must declare the default and the rest parameter, or the tests do not compile, so a new task 5, `planLasagna` (added after the syllabus review, 2026-12-18), has the student's own code call `preparationTime` without its default argument and `quantities` with a spread array.

### `higher-order-functions` ✅

- **Prerequisites**: `loops`
- **Teaches**: Function types such as `function (int) returns boolean`, functions as values, anonymous functions and arrow functions `x => x * 2`, closures, and the array functions `map`, `filter`, `reduce`, `forEach`, `some` and `every`.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`, adapted as on the Scheme track): classify customers and transform their ratings.
- **Note**: As on the Scheme track, the matrix is an array of rows, `int[][]`, and a fifth task scores each cheese.
  A customer is only an array of ratings, without a name, since `tuples` and `records` are not prerequisites.

### `sorting` ✅

- **Prerequisites**: `higher-order-functions`, `records`
- **Teaches**: `sort`, which returns a new sorted array, with `array:ASCENDING` and `array:DESCENDING`, sorting by a key function, sorting records by a field, and which types can be sorted.
- **Concept Exercise**: *Ordering Ordeal* (`ordering-ordeal`, existing story, from `julia/ordering-ordeal`): sort quantities, customers and a production schedule.
- **Note**: Ballerina's `sort` never sorts in place, and its key function must be `isolated`, so it cannot read a local array for Julia's sort permutation.
  The exercise sorts `Order` records by quantity in task 3, in place of Julia's permutation.
  Task 4 sorted them back by `id` until the syllabus review (2026-12-18) found that it repeated task 3; it now sorts by customer, then by `id`, which needs two sorts and relies on stability.

### `enums` ✅

- **Prerequisites**: `match`, `union-types`
- **Teaches**: `enum` declarations, members as string constants, explicit member values, an enum as a union of singleton types, and `match` over an enum.
- **Concept Exercise**: *Logs, Logs, Logs!* (`logs-logs-logs`, existing story, from `csharp/logs-logs-logs`, whose tasks fit better than Go's): parse log levels into an enum, and convert them to short codes.
- **Note**: The stub declares the `LogLevel` enum, since the tests use its members; task 1 gives the members their log codes as values, in place of C#'s task of writing the enum.
  Ballerina 2201.13 does not check that a `match` covers every member of an enum.

### `decimal` ✅

- **Prerequisites**: `loops`
- **Teaches**: The `decimal` type, `d` literals such as `0.1d`, exact decimal arithmetic compared with `float` (`0.1d + 0.2d` is `0.3`), conversion with `<decimal>`, and rounding.
- **Concept Exercise**: *Interest is Interesting* (`interest-is-interesting`, existing story, from `csharp/interest-is-interesting`): compute interest rates, balances, and the years to reach a target.
- **Note**: A fifth task, rounding a balance to cents with `round(2)`, is added to the C# tasks, which have no rounding.
  As in C#, the interest rate is a `float`, which `interest` converts with `<decimal>`.

### `query-expressions` ✅

- **Prerequisites**: `records`, `higher-order-functions`
- **Teaches**: `from ... in ... select`, `where`, `let`, and several `from` clauses for combinations; the result type of a query (an array, or a `string` from a query over a string).
- **Concept Exercise**: *Boutique Suggestions* (`boutique-suggestions`, existing story, from `julia/boutique-suggestions`): combine clothing items into outfits, price them, and filter out clashes.
- **Note**: Items and outfits are records, which the stub declares, in place of Julia's dictionaries and tuples (neither is up the chain).
  Julia's task 1, building an item from tuples, becomes `itemNames`; a new task 5, `affordableOutfits`, practises `let`.

### `query-aggregation` ✅

- **Prerequisites**: `query-expressions`, `sorting`
- **Teaches**: `order by` with `ascending` and `descending` and several keys, `limit`, `collect` with aggregates such as `sum`, `count`, `max` and `min` (on a variable bound by `let` or a binding pattern), `group by`, and query actions with `do`.
- **Concept Exercise**: *Boutique Inventory* (`boutique-inventory`, existing story, from `elixir/boutique-inventory`): sort the inventory by price, find the cheapest items, total the stock overall and by category, and restock items that are running low.
- **Note**: Items are records with a `category` and one `quantity`, in place of Elixir's maps of quantities by size; Elixir's `with_missing_price` and `update_names` are dropped.
  `limit 0` panics in Ballerina 2201.13, so `cheapestItems` must check for a count below 1.

### `tables` ✅

- **Prerequisites**: `records`, `maps`
- **Teaches**: Table types such as `table<Player> key(name)`, table constructors, `add` and `put`, access by key, `hasKey`, `remove`, `foreach` over a table, and key fields being `readonly`.
- **Concept Exercise**: *High Score Board* (`high-score-board`, existing story, from `javascript/high-score-board`, adapted): keep players and scores in a table.
- **Note**: The story fits: the score board is a `table<Player> key(name)`, and the functions change it in place instead of returning it.
  Task 2 replaces an existing player's score (`put`), and task 4 adds a missing player (`hasKey`); JavaScript specifies neither.

### `readonly` ✅

- **Prerequisites**: `records`, `maps`
- **Teaches**: `final` variables, `readonly` and intersection types such as `Account & readonly`, `cloneReadOnly()` and the test `is readonly` (`isReadOnly()` is deprecated in 2201.13), the compile errors and panics when changing an immutable value, and how `const` differs from `final`.
- **Concept Exercise**: *Authentication System* (`authentication-system`, existing story, from `csharp/authentication-system`, adapted to records and maps): make account data that cannot be tampered with.
- **Note**: C#'s tasks are refactorings, which tests cannot check, so each task is a function whose result can be checked: a read-only admin and map of developers, `freeze`, `canEdit` and `withEmail`.
  `final` and `const` are taught but not tested.
  In 2201.13, reading a field after `is readonly` narrows a record variable crashes the compiler, so no task needs it.
  Since the syllabus review (2026-12-18), task 5's instructions and hint say that no `is readonly` test is needed, so that students do not meet the crash.

### `objects` ✅

- **Prerequisites**: `errors`
- **Teaches**: `class` definitions, fields, `init`, `self`, methods, `new`, and `public` and `private` visibility, and how an object differs from a record.
- **Concept Exercise**: *Jedlik's Toys* (`jedliks-toys`, existing story, from `go/jedliks-toys`): drive a remote-controlled car, display its distance and battery, check whether it can finish a track, and reject impossible cars.
- **Note**: The stub declares the `Car` class and its methods, without fields; task 1 adds the fields and `init`.
  `drive` and `init` return errors, which Go's version does not, to practise the `errors` prerequisite.

### `object-types` ✅

- **Prerequisites**: `objects`
- **Teaches**: Object type definitions, classes that satisfy an object type structurally, inclusion with `*`, and `distinct` object types.
- **Concept Exercise**: *Airport Robot* (`airport-robot`, existing story, from `go/airport-robot`): greet travellers in different languages through one object type.
- **Note**: The stub declares an empty `Greeter`, which task 1 fills in, and `Italian` and `Portuguese` with `*Greeter` and method stubs, so that the tests compile; a new task 4 greets with an array of greeters.
  `distinct` object types are in `about.md` only.

### `json` ✅

- **Prerequisites**: `maps`, `errors`
- **Teaches**: The `json` type, JSON literals, `map<json>`, accessing fields of a `json` value, `toJson` and `toJsonString`, `fromJsonString`, and converting to a record with `cloneWithType` or `fromJsonWithType`.
- **Concept Exercise**: *GitHup API* (`githup-api`, existing story, from `elm/githup-api`): read pull-request comments from a code-hosting site's JSON, and write a new comment back as JSON.
- **Note**: The stub declares `User`, and a `Comment` with only some of its fields, which task 4 completes; the record types do the work of most of Elm's decoders.

### `regular-expressions` ✅

- **Prerequisites**: `nil`
- **Teaches**: Regular expression literals `` re `...` ``, `isFullMatch`, `find` and `findAll`, capture groups with `findGroups`, `replace` and `replaceAll`, and `split`.
- **Concept Exercise**: *Regular Chatbot* (`regular-chatbot`, existing story, from `julia/regular-chatbot`): check commands and phone numbers, remove emojis, and extract links.
- **Note**: Task 5 (greeting by name) practises `findGroups`; `split`, `replace` and `find` are in `about.md` only. In 2201.13, groups that take no part in a match are dropped from `Groups`, which `about.md` warns about.

### `bitwise-operations` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `&`, `|`, `^` and `~`, the shifts `<<`, `>>` and `>>>`, and hexadecimal literals such as `0xFF` (Ballerina has no binary literals).
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits.
- **Note**: A new task 5, `isBitSet`, practises `1 << n` and the precedence of `&` below `!=`.
  The prerequisite was `numbers` until the syllabus review (2026-12-18) found that task 5 needs `==` or `!=`, which `conditionals` teaches.

### `recursion` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: Recursive functions, base cases, and the stack overflow when recursion goes too deep.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`, as on the Scheme and Fortran tracks): compute factorials, double factorials and an approximation of π.
- **Note**: Ballerina does not optimize tail calls, and overflows the stack at around ten thousand calls deep, so the exercise asks for recursion, not tail recursion; `limit` is a reserved word, so the parameter is `maxTerm`.

### `randomness` ✅

- **Prerequisites**: `string-templates`, `errors`
- **Teaches**: Importing `ballerina/random`, `random:createIntInRange`, which returns `int|error`, and `random:createDecimal`, which returns a `float` from 0 up to 1, and picking random elements from an array.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`): generate random planets, registry numbers and stardates.
- **Note**: `createIntInRange` excludes its end, and `ballerina/random` cannot be seeded, so the tests are statistical. The exercise's `Dependencies.toml` must be generated with the exemplar in place, so that it lists `random` and `time`.

### `dates-times` ✅

- **Prerequisites**: `errors`, `string-templates`
- **Teaches**: Importing `ballerina/time`, the `time:Utc` and `time:Civil` types, `time:utcNow`, `time:civilFromString` and `time:utcFromString` (RFC 3339 only), `time:utcToCivil` and `time:utcFromCivil`, and `time:utcAddSeconds` and `time:utcDiffSeconds`.
- **Concept Exercise**: *Booking up for Beauty* (`booking-up-for-beauty`, existing story, from `julia/booking-up-for-beauty`, adapted): parse, check and describe appointment dates.
- **Note**: `ballerina/time` parses only RFC 3339, so task 1 parses `"2023-07-25T13:45:00Z"` instead of Julia's US format (decided 2026-12-18). A new task 6, `reminderTime`, practises `time:utcAddSeconds`.

### `xml` ✅

- **Prerequisites**: `query-expressions`, `string-templates`, `errors`
- **Teaches**: The `xml` type, XML literals and templates, XML sequences, element names, attributes and `data()`, navigation such as `x/<tag>`, and queries over XML.
- **Concept Exercise**: None: docs only
- **Note**: Nothing on the website leads to a docs-only concept, since no exercise unlocks it; `json/about.md` links it (since 2026-12-18).
  Its prerequisites were widened from `query-expressions` after the syllabus review found that its introduction uses string templates and `check`.
  Still open: making the practice exercise `basics-transformation-xml` practise `xml`, or writing a concept exercise for it.
