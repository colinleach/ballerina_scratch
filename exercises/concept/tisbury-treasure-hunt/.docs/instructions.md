# Instructions

Azara and Rui are teammates competing in a pirate-themed treasure hunt.
One has a list of treasures with map coordinates, the other a list of location names with map coordinates.
They have also been given blank maps with a starting place marked YOU ARE HERE.

Azara's list:

| Treasure                    | Coordinates |
| --------------------------- | ----------- |
| Amethyst Octopus            | 1F          |
| Angry Monkey Figurine       | 5B          |
| Antique Glass Fishnet Float | 3D          |
| Brass Spyglass              | 4B          |
| Carved Wooden Elephant      | 8C          |
| Crystal Crab                | 6A          |
| Glass Starfish              | 6D          |
| Model Ship in Large Bottle  | 8A          |
| Pirate Flag                 | 7F          |
| Robot Parrot                | 1C          |
| Scrimshaw Whale's Tooth     | 2A          |
| Silver Seahorse             | 4E          |
| Vintage Pirate Hat          | 7E          |

Rui's list:

| Location Name                         | Coordinates | Quadrant  |
| ------------------------------------- | ----------- | --------- |
| Seaside Cottages                      | ["1", "C"]  | Blue      |
| Aqua Lagoon (Island of Mystery)       | ["1", "F"]  | Yellow    |
| Deserted Docks                        | ["2", "A"]  | Blue      |
| Spiky Rocks                           | ["3", "D"]  | Yellow    |
| Abandoned Lighthouse                  | ["4", "B"]  | Blue      |
| Hidden Spring (Island of Mystery)     | ["4", "E"]  | Yellow    |
| Stormy Breakwater                     | ["5", "B"]  | Purple    |
| Old Schooner                          | ["6", "A"]  | Purple    |
| Tangled Seaweed Patch                 | ["6", "D"]  | Orange    |
| Quiet Inlet (Island of Mystery)       | ["7", "E"]  | Orange    |
| Windswept Hilltop (Island of Mystery) | ["7", "F"]  | Orange    |
| Harbor Managers Office                | ["8", "A"]  | Purple    |
| Foggy Seacave                         | ["8", "C"]  | Purple    |

But things are a bit disorganized.
Azara writes each coordinate as a string, such as `"2A"`, while Rui writes it as a tuple of two strings, such as `["2", "A"]`.
They have to keep looking from one list to the other to work out which treasures go with which locations.

In Ballerina, an entry in Azara's list is a tuple of the treasure and its coordinate, of type `[string, string]`:

```ballerina
["Scrimshaw Whale's Tooth", "2A"]
```

An entry in Rui's list is a tuple of the location, its coordinate and its quadrant, of type `[string, [string, string], string]`:

```ballerina
["Deserted Docks", ["2", "A"], "Blue"]
```

Being budding Ballerina programmers, they have come to you for help in writing a few functions to organize their hunt.

## 1. Extract coordinates

Complete the `getCoordinate` function, which takes an entry from Azara's list, `azaraRecord`, and returns only its coordinate:

```ballerina
getCoordinate(["Scrimshaw Whale's Tooth", "2A"])
// => "2A"
```

## 2. Format coordinates

Complete the `convertCoordinate` function, which takes a coordinate in Azara's format, `coordinate`, such as `"2A"`, and returns it in Rui's format, as a tuple of its digit and its letter:

```ballerina
convertCoordinate("2A")
// => ["2", "A"]
```

## 3. Match coordinates

Complete the `compareRecords` function, which takes an entry from Azara's list, `azaraRecord`, and an entry from Rui's list, `ruiRecord`.
It returns `true` if their coordinates are the same, and `false` otherwise:

```ballerina
compareRecords(["Brass Spyglass", "4B"], ["Seaside Cottages", ["1", "C"], "Blue"])
// => false

compareRecords(["Model Ship in Large Bottle", "8A"], ["Harbor Managers Office", ["8", "A"], "Purple"])
// => true
```

## 4. Combine matched records

Complete the `createRecord` function, which takes an entry from Azara's list, `azaraRecord`, and an entry from Rui's list, `ruiRecord`.
It returns a single tuple of four strings: the coordinate in Azara's format, the location, the quadrant and the treasure.

```ballerina
createRecord(["Brass Spyglass", "4B"], ["Abandoned Lighthouse", ["4", "B"], "Blue"])
// => ["4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass"]
```

The two entries always have matching coordinates, so the function does not need to check them.
