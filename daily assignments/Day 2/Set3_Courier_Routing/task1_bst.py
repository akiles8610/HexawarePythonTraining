
class Node:
    def __init__(self, code):
        self.code = code
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, code):
        if self.root is None:
            self.root = Node(code)
        else:
            self.insert_node(self.root, code)

    def insert_node(self, current, code):
        if code < current.code:
            if current.left is None:
                current.left = Node(code)
            else:
                self.insert_node(current.left, code)
        elif code > current.code:
            if current.right is None:
                current.right = Node(code)
            else:
                self.insert_node(current.right, code)
        else:
            print(code, "already exists")

    def search(self, code):
        current = self.root

        while current is not None:
            if current.code == code:
                return True
            elif code < current.code:
                current = current.left
            else:
                current = current.right

        return False

    def height(self, current):
        if current is None:
            return -1

        left_height = self.height(current.left)
        right_height = self.height(current.right)

        return 1 + max(left_height, right_height)

    def inorder(self, current):
        if current is not None:
            self.inorder(current.left)
            print(current.code, end=" ")
            self.inorder(current.right)


tree = BST()

hub_codes = [50, 30, 70, 20, 40, 60, 80]

for code in hub_codes:
    tree.insert(code)

print("Inorder Traversal:")
tree.inorder(tree.root)

print("\n\nSearch Hub 40:", tree.search(40))
print("Search Hub 90:", tree.search(90))

print("Tree Height:", tree.height(tree.root))

sorted_tree = BST()

sorted_codes = [10, 20, 30, 40, 50, 60, 70]

for code in sorted_codes:
    sorted_tree.insert(code)

print("Height with Sorted Input:", sorted_tree.height(sorted_tree.root))
