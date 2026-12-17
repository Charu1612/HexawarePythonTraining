from collections import deque

import course
def learning_order(graph):
    indegree={course:0 for course in graph}
    for course in graph:
        for neighbour in graph[course]:
            indegree[neighbour]+=1
    queue=deque()
    for course in indegree:
        if indegree[course]==0:
            queue.append(course)
    order=[]
    while queue:
        course=queue.popleft()
        order.append(course)
        for neighbour in graph[course]:
            indegree[neighbour]-=1
            if indegree[neighbour]==0:
                queue.append(neighbour)
    if len(order)!=len(graph):
        return "Circular prerequisite detected"
    return order
graph={
    "Python":["FastAPI"],
    "SQL":["FastAPI"],
    "FastAPI":["Full Stack"],
    "React":["Full Stack"],
    "Full Stack":[]
}
print(learning_order(graph))


#DFS: Detecting circular prerequisites
def has_cycle(graph):
 state = {course: 0 for course in graph}
 def dfs(course):
    if state[course] == 1:
        return True
    if state[course] == 2:
        return False
    state[course] = 1
    for neighbour in graph[course]:
        if dfs(neighbour):
            return True
    state[course] = 2
    return False
 for course in graph:
    if dfs(course):
        return True
 return False
graph = {
 "Python": ["FastAPI"],
 "FastAPI": ["Full Stack"],
 "Full Stack": ["Python"]
}
print("Circular prerequisite:", has_cycle(graph))
