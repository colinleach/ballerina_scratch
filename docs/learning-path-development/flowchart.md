# Concept tree for the Ballerina syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `xml`.

```mermaid
graph TD

start(("Start")) --basics--> basics["lasagna"]
style basics fill:#0f0

basics --booleans--> booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans --numbers--> numbers["currency-exchange"]
style numbers fill:#0f0

numbers --conditionals--> conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals --strings--> strings["log-levels"]
style strings fill:#0f0

conditionals --arrays--> arrays["elyses-enchantments"]
style arrays fill:#0f0

arrays --loops--> loops["bird-watcher"]
style loops fill:#0f0

strings --match--> match["blackjack"]
style match fill:#0f0

strings --nil--> nil["name-badges"]
loops --nil--> nil["name-badges"]
style nil fill:#0f0

nil --records--> records["need-for-speed"]
style records fill:#0f0

records --union-types--> union-types["sorting-room"]
style union-types fill:#0f0

union-types --errors--> errors["factory-sensors"]
style errors fill:#0f0

strings --tuples--> tuples["tisbury-treasure-hunt"]
arrays --tuples--> tuples["tisbury-treasure-hunt"]
style tuples fill:#0f0

nil --maps--> maps["inventory-management"]
tuples --maps--> maps["inventory-management"]
style maps fill:#0f0

strings --string-templates--> string-templates["party-robot"]
style string-templates fill:#0f0

strings --code-points--> code-points["squeaky-clean"]
loops --code-points--> code-points["squeaky-clean"]
style code-points fill:#0f0

tuples --function-parameters--> function-parameters["lasagna-master"]
loops --function-parameters--> function-parameters["lasagna-master"]
style function-parameters fill:#0f0

loops --higher-order-functions--> higher-order-functions["cheese-club"]
style higher-order-functions fill:#0f0

higher-order-functions --sorting--> sorting["ordering-ordeal"]
records --sorting--> sorting["ordering-ordeal"]
style sorting fill:#0f0

match --enums--> enums["logs-logs-logs"]
union-types --enums--> enums["logs-logs-logs"]
style enums fill:#0f0

loops --decimal--> decimal["interest-is-interesting"]
style decimal fill:#0f0

records --query-expressions--> query-expressions["boutique-suggestions"]
higher-order-functions --query-expressions--> query-expressions["boutique-suggestions"]
style query-expressions fill:#0f0

query-expressions --query-aggregation--> query-aggregation["boutique-inventory"]
sorting --query-aggregation--> query-aggregation["boutique-inventory"]
style query-aggregation fill:#0f0

records --tables--> tables["high-score-board"]
maps --tables--> tables["high-score-board"]
style tables fill:#0f0

records --readonly--> readonly["authentication-system"]
maps --readonly--> readonly["authentication-system"]
style readonly fill:#0f0

errors --objects--> objects["jedliks-toys"]
style objects fill:#0f0

objects --object-types--> object-types["airport-robot"]
style object-types fill:#0f0

maps --json--> json["githup-api"]
errors --json--> json["githup-api"]
style json fill:#0f0

nil --regular-expressions--> regular-expressions["regular-chatbot"]
style regular-expressions fill:#0f0

conditionals --bitwise-operations--> bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

conditionals --recursion--> recursion["pipers-pie"]
style recursion fill:#0f0

string-templates --randomness--> randomness["captains-log"]
errors --randomness--> randomness["captains-log"]
style randomness fill:#0f0

errors --dates-times--> dates-times["booking-up-for-beauty"]
string-templates --dates-times--> dates-times["booking-up-for-beauty"]
style dates-times fill:#0f0
```
