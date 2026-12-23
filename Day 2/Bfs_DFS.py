
from collections import deque

# 1. Adjacency List
courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}

print("Adjacency List:")
print(courses)


# 2. Adjacency Matrix
course_names = list(courses.keys())

matrix = [
    [0, 1, 0, 0, 0],
    [0, 0, 1, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 0, 0]
]

print("\nAdjacency Matrix:")
for row in matrix:
    print(row)


# 3. BFS Traversal
def bfs(graph, start):
    visited = {start}
    queue = deque([start])

    while queue:
        node = queue.popleft()
        print(node, end=" ")

        for neighbour in graph.get(node, []):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)


# 4. DFS Traversal
def dfs(graph, node, visited=None):
    if visited is None:
        visited = set()

    if node in visited:
        return

    visited.add(node)
    print(node, end=" ")

    for neighbour in graph.get(node, []):
        dfs(graph, neighbour, visited)


# 5. BFS Shortest Path
def find_path(graph, start, target):
    visited = {start}
    queue = deque([(start, [start])])

    while queue:
        node, path = queue.popleft()

        if node == target:
            return path

        for neighbour in graph.get(node, []):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))

    return None


print("\n\nBFS Traversal:")
bfs(courses, "Python Basics")

print("\n\nDFS Traversal:")
dfs(courses, "Python Basics")

print("\n\nBFS Path:")
print(find_path(courses, "Python Basics", "Machine Learning"))


# --------------------------------------------------
# Approach: Adjacency list and matrix represent the graph.
# BFS uses a queue; DFS uses recursion.
# BFS finds the shortest path in an unweighted graph.
# Time Complexity: BFS and DFS O(V + E).
# Adjacency Matrix Space: O(V²).
# Adjacency List Space: O(V + E).
# Edge Cases: Empty graph, disconnected nodes, no path.
# --------------------------------------------------
