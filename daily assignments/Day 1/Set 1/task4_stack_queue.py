
from collections import deque

class Stack:
    def __init__(self):
        self.items = []

    def push(self, value):
        self.items.append(value)

    def pop(self):
        if len(self.items) == 0:
            return "Stack is empty"
        return self.items.pop()

s = Stack()

s.push("Edit Order 101")
s.push("Edit Order 102")
s.push("Edit Order 103")

print("Custom Stack:")
print("Undo:", s.pop())
print("Undo:", s.pop())

built_stack = []

built_stack.append("Edit Order 101")
built_stack.append("Edit Order 102")
built_stack.append("Edit Order 103")

print("\nBuilt-in Stack:")
print("Undo:", built_stack.pop())
print("Undo:", built_stack.pop())


class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, value):
        self.items.append(value)

    def dequeue(self):
        if len(self.items) == 0:
            return "Queue is empty"
        return self.items.pop(0)

q = Queue()

q.enqueue(101)
q.enqueue(102)
q.enqueue(103)

print("\nCustom Queue:")
print("Dispatch:", q.dequeue())
print("Dispatch:", q.dequeue())

built_queue = deque()

built_queue.append(101)
built_queue.append(102)
built_queue.append(103)

print("\nBuilt-in Queue:")
print("Dispatch:", built_queue.popleft())
print("Dispatch:", built_queue.popleft())
