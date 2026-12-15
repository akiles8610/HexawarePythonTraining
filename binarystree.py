class Node:
    def __init__(self,data):
        self.data=data
        self.left=None
        self.right=None
        
def insert(root,data):
    if root is None:
        return Node(data)
    if data<root.data:
        root.left=insert(root.left,data)
    elif data>root.data:
        root.right=insert(root.right,data)
    return root
def inorder(root):
    if root:
        inorder(root.left)
        print(root.data,end=" ")
        inorder(root.right)
def preorder(root):
    if root:
        print(root.data,end=" ")
        preorder(root.left)
        preorder(root.right)
def postorder(root):
    if root:
      postorder(root.left)
      postorder(root.right)
      print(root.data,end=" ")

def search(key,root):
    if root is None:
        return False
    elif root.data==key:
        return True;
    if key<root.data:
        return search(key,root.left)
    return search(key,root.right)
    
root=None
for data in [50,30,70,20,40,60,80]:
    root=insert(root,data)
print("Inorder:"); inorder(root)
print("\nPreorder:"); preorder(root)
print("\nPostorder:"); postorder(root)
print("\nSearch 40:", search(40,root))
print("Search 90:", search(90,root))

        