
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

        elif value > current.value:
            if current.right is None:
                current.right = Node(value)
            else:
                self.insert_value(current.right, value)

        else:
            print("Duplicate claim ID:", value)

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

claims = [500, 300, 700, 200, 400, 600, 800,
          100, 250, 350, 450, 550, 650, 750, 900]

for claim in claims:
    tree.insert(claim)

print("Inorder Traversal:")
tree.inorder(tree.root)

print("\nPreorder Traversal:")
tree.preorder(tree.root)

print("\nPostorder Traversal:")
tree.postorder(tree.root)

print("\n\nSearching Claim ID 400:")
print("Found" if tree.search(400) else "Not Found")

print("\nSearching Claim ID 1000:")
print("Found" if tree.search(1000) else "Not Found")

print("\nTesting Duplicate:")
tree.insert(400)

print("\nTesting Empty Tree:")
empty_tree = BST()
print("Found" if empty_tree.search(100) else "Not Found")
empty_tree.inorder(empty_tree.root)
print("Empty tree handled successfully")
