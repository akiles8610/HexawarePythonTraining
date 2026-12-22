
from collections import deque

graph = {
    "H1": ["H2", "H3"],
    "H2": ["H4", "H5"],
    "H3": ["H5", "H8"],
    "H4": ["H6"],
    "H5": ["H6", "H7"],
    "H6": ["H9"],
    "H7": ["H9"],
    "H8": ["H10"],
    "H9": ["H10"],
    "H10": []
}


def bfs(graph, start, destination):
    queue = deque([(start, [start])])
    visited = set()

    while queue:
        current, path = queue.popleft()

        if current == destination:
            return path

        if current not in visited:
            visited.add(current)

            for neighbor in graph[current]:
                if neighbor not in visited:
                    queue.append((neighbor, path + [neighbor]))

    return None


def dfs(graph, start, visited=None):
    if visited is None:
        visited = set()

    visited.add(start)

    for neighbor in graph[start]:
        if neighbor not in visited:
            dfs(graph, neighbor, visited)

    return visited


print("Shortest Route from H1 to H10:")

route = bfs(graph, "H1", "H10")

if route:
    print(" -> ".join(route))
    print("Number of Hops:", len(route) - 1)
else:
    print("No Route Found")

print("\nHubs Reachable from Central Depot H1:")

reachable = dfs(graph, "H1")

for hub in sorted(reachable):
    print(hub)

print("\nTotal Reachable Hubs:", len(reachable))

print("\nEmpty Graph Test:")
empty_graph = {}
print("Reachable Hubs:", dfs(empty_graph, "H1") if "H1" in empty_graph else set())
print("Shortest Route:", bfs(empty_graph, "H1", "H10") if "H1" in empty_graph else None)
