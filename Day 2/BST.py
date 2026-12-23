
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


def insert(root, value):
    if root is None:
        return Node(value)

    if value < root.value:
        root.left = insert(root.left, value)
    elif value > root.value:
        root.right = insert(root.right, value)

    return root


def inorder(root):
    if root:
        inorder(root.left)
        print(root.value, end=" ")
        inorder(root.right)


def preorder(root):
    if root:
        print(root.value, end=" ")
        preorder(root.left)
        preorder(root.right)


def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value, end=" ")


def search(root, target):
    if root is None:
        return False

    if root.value == target:
        return True
    elif target < root.value:
        return search(root.left, target)
    else:
        return search(root.right, target)


# Insert values into BST
values = [50, 30, 70, 20, 40, 60, 80]

root = None

for value in values:
    root = insert(root, value)


# Display traversals
print("Inorder Traversal:")
inorder(root)

print("\nPreorder Traversal:")
preorder(root)

print("\nPostorder Traversal:")
postorder(root)


# Search for a value
target = 60

if search(root, target):
    print("\n\n", target, "is found in BST")
else:
    print("\n\n", target, "is not found in BST")
# Approach: BST insertion, traversals and recursive search.

# Sample Output:
# Inorder: 20 30 40 50 60 70 80
# Preorder: 50 30 20 40 70 60 80
# Postorder: 20 40 30 60 80 70 50
# Search: 60 is found

# Time Complexity:
# Insert/Search: O(log n) average, O(n) worst.
# Traversals: O(n).

# Space Complexity: O(n) for BST, O(h) recursion.

# Edge Cases: Empty tree, missing value, duplicates,
# and single-node tree.
