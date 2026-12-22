
from collections import deque

graph = {
    "Registration": ["Assessment"],
    "Assessment": ["Surveyor", "Settlement"],
    "Surveyor": ["Settlement"],
    "Settlement": []
}


# BFS Shortest Path
def shortest_path(graph, start, end):
    if start not in graph or end not in graph:
        return None

    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        node, path = queue.popleft()

        if node == end:
            return path

        for neighbor in graph[node]:
            if neighbor not in visited:
                visited.add(neighbor)
                queue.append((neighbor, path + [neighbor]))

    return None


# DFS Cycle Detection
def has_cycle(graph):
    visited = set()
    path = set()

    def dfs(node):
        visited.add(node)
        path.add(node)

        for neighbor in graph[node]:
            if neighbor in path:
                return True

            if neighbor not in visited:
                if dfs(neighbor):
                    return True

        path.remove(node)
        return False

    for node in graph:
        if node not in visited:
            if dfs(node):
                return True

    return False


# Display shortest path
print("Shortest Approval Path:")

result = shortest_path(graph, "Registration", "Settlement")

if result:
    print(" -> ".join(result))
    print("Number of Stages:", len(result) - 1)
else:
    print("No Path Found")


# Cycle detection
print("\nCircular Dependency:")

if has_cycle(graph):
    print("Cycle Detected")
else:
    print("No Cycle Detected")


# Add a circular dependency
graph["Settlement"].append("Assessment")

print("\nAfter Adding Circular Dependency:")

if has_cycle(graph):
    print("Cycle Detected")
else:
    print("No Cycle Detected")


# Empty graph test
empty_graph = {}

print("\nEmpty Graph Test:")
print("Cycle Detected" if has_cycle(empty_graph) else "No Cycle Detected")
print("Shortest Path:", shortest_path(empty_graph, "A", "B"))
