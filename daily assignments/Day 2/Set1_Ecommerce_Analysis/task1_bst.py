
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None

class BST:
    def __init__(self):
        self.root = None

    def insert(self, value):
        if self.root is None:
            self.root = Node(value)
        else:
            self.insert_value(self.root, value)

    def insert_value(self, current, value):
        if value < current.value:
            if current.left is None:
                current.left = Node(value)
            else:
                self.insert_value(current.left, value)
        else:
            if current.right is None:
                current.right = Node(value)
            else:
                self.insert_value(current.right, value)

    def search(self, value):
        current = self.root

        while current is not None:
            if current.value == value:
                return True
            elif value < current.value:
                current = current.left
            else:
                current = current.right

        return False

    def inorder(self, current):
        if current:
            self.inorder(current.left)
            print(current.value, end=" ")
            self.inorder(current.right)

    def preorder(self, current):
        if current:
            print(current.value, end=" ")
            self.preorder(current.left)
            self.preorder(current.right)

    def postorder(self, current):
        if current:
            self.postorder(current.left)
            self.postorder(current.right)
            print(current.value, end=" ")


tree = BST()

categories = [50, 30, 70, 20, 40, 60, 80, 10, 25, 35, 45, 55, 65, 75, 90]

for value in categories:
    tree.insert(value)

print("Inorder Traversal:")
tree.inorder(tree.root)

print("\nPreorder Traversal:")
tree.preorder(tree.root)

print("\nPostorder Traversal:")
tree.postorder(tree.root)

print("\n\nSearching for category 40:")
print("Found" if tree.search(40) else "Not Found")

print("Searching for category 100:")
print("Found" if tree.search(100) else "Not Found")
