
learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]

# Identify duplicate IDs using set
seen = set()
duplicates = set()

for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)

print("Duplicate IDs:", sorted(duplicates))


# Create learner dictionary
learners = {
    101: "Amit",
    102: "Neha",
    103: "Raj",
    104: "Priya",
    105: "Arun",
    106: "Kumar"
}

print("Learners:", learners)


# Search learner using ID
search_id = 102
print("Search:", learners.get(search_id, "Learner not found"))


# Update learner name
learners[105] = "Gopi"
print("Updated Learners:", learners)


# Compare dictionary lookup with list search
learner_list = list(learners.items())

print("Dictionary Lookup:", learners.get(103))

result = "Not found"
for learner_id, name in learner_list:
    if learner_id == 103:
        result = name
        break

print("List Search:", result)


# --------------------------------------------------
# Approach: Set for duplicates, dictionary for records.
# Time Complexity: Set/Dictionary lookup O(1) average.
# List search: O(n).
# Space Complexity: O(n).
# Edge Cases: No duplicates, empty list, missing ID.
# --------------------------------------------------
