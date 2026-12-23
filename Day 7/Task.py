
learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

search_id = 103
found = False

for learner in learners:
    if learner["id"] == search_id:
        print("Learner found:", learner)
        found = True
        break

if not found:
    print("Learner not found")

for i in range(len(learners)):
    for j in range(len(learners) - i - 1):
        if learners[j]["score"] < learners[j + 1]["score"]:
            learners[j], learners[j + 1] = learners[j + 1], learners[j]

print("\nSorted by score (Descending):")
for learner in learners:
    print(learner)

scores = [learner["score"] for learner in learners]

seen = set()
duplicates = set()

for score in scores:
    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate scores:", duplicates)

average = sum(scores) / len(scores)

print("\nAverage assessment score:", average)
