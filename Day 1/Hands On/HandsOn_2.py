learners = [
{"id": 101, "name": "Amit", "score": 75},
{"id": 102, "name": "Neha", "score": 92},
{"id": 103, "name": "Raj", "score": 68},
{"id": 104, "name": "Priya", "score": 85}
]

def sort_learners(learners):
    n = len(learners)
    for i in range(n):
        swap = False
        for j in range(0, n - i - 1):
            if learners[j]["score"] < learners[j + 1]["score"]:
                learners[j], learners[j + 1] = learners[j + 1], learners[j]
                swap = True
        if not swap:
            break
    return learners
result = sort_learners(learners)
for learner in result:
    print(learner["name"], "-", learner["score"])