
from collections import deque

graph = {
    "cart": ["pricing"],
    "pricing": ["inventory"],
    "inventory": ["database"],
    "database": [],
    "payment": ["database"],
    "notification": ["payment"]
}

# BFS Traversal
def bfs(graph, start):
    visited = []
    queue = deque([start])

    while queue:
        node = queue.popleft()

        if node not in visited:
            visited.append(node)

            for neighbor in graph[node]:
                if neighbor not in visited:
                    queue.append(neighbor)

    return visited


# DFS Traversal
def dfs(graph, node, visited=None):
    if visited is None:
        visited = []

    if node not in visited:
        visited.append(node)

        for neighbor in graph[node]:
            dfs(graph, neighbor, visited)

    return visited


# Topological Sort using DFS
def topological_sort(graph):
    visited = set()
    stack = []

    def visit(node):
        if node in visited:
            return

        visited.add(node)

        for neighbor in graph[node]:
            visit(neighbor)

        stack.append(node)

    for node in graph:
        visit(node)

    stack.reverse()
    return stack


# Cycle Detection using DFS
def has_cycle(graph):
    visited = set()
    path = set()

    def check(node):
        if node in path:
            return True

        if node in visited:
            return False

        visited.add(node)
        path.add(node)

        for neighbor in graph[node]:
            if check(neighbor):
                return True

        path.remove(node)
        return False

    for node in graph:
        if check(node):
            return True

    return False


print("BFS Traversal:")
print(bfs(graph, "cart"))

print("\nDFS Traversal:")
print(dfs(graph, "cart"))

print("\nDeployment Order:")
print(topological_sort(graph))

print("\nCircular Dependency:")
print("Detected" if has_cycle(graph) else "Not Detected")


# Adding circular dependency
graph["database"].append("cart")

print("\nAfter Adding Circular Dependency:")
print("Detected" if has_cycle(graph) else "Not Detected")
