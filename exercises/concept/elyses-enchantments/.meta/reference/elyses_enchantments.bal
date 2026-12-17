public function getItem(int[] stack, int position) returns int {
    return stack[position];
}

public function setItem(int[] stack, int position, int replacementCard) returns int[] {
    stack[position] = replacementCard;
    return stack;
}

public function insertItemAtTop(int[] stack, int newCard) returns int[] {
    stack.push(newCard);
    return stack;
}

public function removeItem(int[] stack, int position) returns int[] {
    _ = stack.remove(position);
    return stack;
}

public function removeItemFromTop(int[] stack) returns int[] {
    _ = stack.pop();
    return stack;
}

public function insertItemAtBottom(int[] stack, int newCard) returns int[] {
    stack.unshift(newCard);
    return stack;
}

public function removeItemAtBottom(int[] stack) returns int[] {
    _ = stack.shift();
    return stack;
}

public function checkSizeOfStack(int[] stack, int stackSize) returns boolean {
    return stack.length() == stackSize;
}
