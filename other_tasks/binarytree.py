
class Node:
    def __init__(self, data):
        self.data = data
        self.left = None
        self.right = None

def insert(node, key):
    if node is None:
        return Node(key)
    if key < node.data:
        node.left = insert(node.left, key)
    elif key > node.data:
        node.right = insert(node.right, key)
    return node

def search(node, key):
    if node is None:
        return False
    if key == node.data:
        return True
    if key < node.data:
        return search(node.left, key)
    return search(node.right, key)

def inorder(node):
    if node is None:
        return []
    return inorder(node.left) + [node.data] + inorder(node.right)

def preorder(node):
    if node is None:
        return []
    return [node.data] + preorder(node.left) + preorder(node.right)

def postorder(node):
    if node is None:
        return []
    return postorder(node.left) + postorder(node.right) + [node.data]

categories = [
    "Java", "Cloud", "Python", "AI",
    "DevOps", "Machine Learning", "Web Development"
]

root = None

for category in categories:
    root = insert(root, category)

print("Inorder:", " | ".join(inorder(root)))
print("Preorder:", " | ".join(preorder(root)))
print("Postorder:", " | ".join(postorder(root)))
print("DevOps found:", search(root, "DevOps"))
print("SQL found:", search(root, "SQL"))

root = insert(root, "SQL")

print("After insert:", " | ".join(inorder(root)))
print("SQL found:", search(root, "SQL"))
