# Instructions

In this exercise you will write code to create name badges for factory employees to wear.
Employees have an ID, a name and a department.
Badge labels are formatted as follows: `"[id] - name - DEPARTMENT"`.

## 1. Create a badge for an employee

Complete the `nameBadge` function, which takes an ID, `id`, a name, `name`, and a department, `department`.
It returns the badge label, with the department name in uppercase:

```ballerina
nameBadge(67, "Katherine Williams", "Strategic Communication")
// => "[67] - Katherine Williams - STRATEGIC COMMUNICATION"
```

## 2. Create a badge for a new employee

Because of a quirk in the computer system, new employees sometimes do not have an ID yet when they start working at the factory.
As badges are required, they receive a temporary badge without the ID.

Extend the `nameBadge` function.
When the ID is nil, it creates a badge without the ID and the ` - ` after it:

```ballerina
nameBadge((), "Robert Johnson", "Procurement")
// => "Robert Johnson - PROCUREMENT"
```

## 3. Create a badge for the owner

Even the factory's owner has to wear a badge at all times.
However, the owner does not have a department, and never will: they are above all the departments.
In this case, the label shows `OWNER` in place of the department name.

Extend the `nameBadge` function.
When the department is nil, the badge belongs to the owner:

```ballerina
nameBadge(204, "Rachel Miller", ())
// => "[204] - Rachel Miller - OWNER"
```

The owner can also be a new employee, without an ID:

```ballerina
nameBadge((), "Rachel Miller", ())
// => "Rachel Miller - OWNER"
```

## 4. Calculate the total salary of employees with no ID

As a rough measure of how well IDs are being issued, you want to see the total salary of the employees who have no ID.
A high value means that many people are waiting, or that the problem is affecting senior people: both are bad.

Complete the `salariesNoId` function, which takes an array of IDs, `ids`, and an array of salaries, `salaries`.
The two arrays have the same length, and `salaries[i]` is the salary of the employee whose ID is `ids[i]`.
It returns the total salary of the employees whose ID is nil:

```ballerina
salariesNoId([204, (), 210, 352, (), 263], [23000, 21000, 47000, 35000, 17000, 101000])
// => 38000
```
