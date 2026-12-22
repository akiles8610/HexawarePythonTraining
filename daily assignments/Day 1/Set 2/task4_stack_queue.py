
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if len(self.items) == 0:
            return "Queue is empty"
        return self.items.pop(0)

    def display(self):
        print(self.items)


class Stack:
    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if len(self.items) == 0:
            return "Stack is empty"
        return self.items.pop()

    def display(self):
        print(self.items)


print("MANUAL REVIEW QUEUE")

review_queue = Queue()

review_queue.enqueue("TXN101")
review_queue.enqueue("TXN102")
review_queue.enqueue("TXN103")

print("Waiting transactions:")
review_queue.display()

print("Reviewed transaction:", review_queue.dequeue())

print("Remaining transactions:")
review_queue.display()


print("\nADJUSTMENT STACK")

adjustment_stack = Stack()

adjustment_stack.push("Adjustment 100")
adjustment_stack.push("Adjustment 200")
adjustment_stack.push("Adjustment 300")

print("Current adjustments:")
adjustment_stack.display()

print("Reversed adjustment:", adjustment_stack.pop())

print("Remaining adjustments:")
adjustment_stack.display()
