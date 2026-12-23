enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java")]

def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicates = set()
    for enrollment in enrollments:
        if enrollment in seen:
            duplicates.add(enrollment)
        else:
            seen.add(enrollment)
    return list(duplicates)
print(find_duplicate_enrollments(enrollments))