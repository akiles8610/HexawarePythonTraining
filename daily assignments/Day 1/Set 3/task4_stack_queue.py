
class Queue:
    def __init__(self):
        self.items = []

    def enqueue(self, patient):
        self.items.append(patient)

    def dequeue(self):
        if len(self.items) == 0:
            return "No patients waiting"
        return self.items.pop(0)

    def display(self):
        print(self.items)


class Stack:
    def __init__(self):
        self.items = []

    def push(self, patient):
        self.items.append(patient)

    def pop(self):
        if len(self.items) == 0:
            return "No patient history"
        return self.items.pop()

    def display(self):
        print(self.items)


print("WALK-IN PATIENT QUEUE")

patient_queue = Queue()

patient_queue.enqueue("Patient101")
patient_queue.enqueue("Patient102")
patient_queue.enqueue("Patient103")

print("Waiting patients:")
patient_queue.display()

print("Next patient:", patient_queue.dequeue())

print("Remaining patients:")
patient_queue.display()


print("\nRECENT PATIENT HISTORY STACK")

patient_stack = Stack()

patient_stack.push("Patient101")
patient_stack.push("Patient102")
patient_stack.push("Patient103")

print("Viewed patients:")
patient_stack.display()

print("Recently viewed patient:", patient_stack.pop())

print("Remaining history:")
patient_stack.display()
