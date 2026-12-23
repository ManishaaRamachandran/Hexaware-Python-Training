
def two_sum(scores, target):
    left = 0
    right = len(scores) - 1

    while left < right:
        total = scores[left] + scores[right]

        if total == target:
            return left, right
        elif total < target:
            left += 1
        else:
            right -= 1

    return -1


scores = [10, 20, 30, 40, 50, 60, 70]
target = 90

result = two_sum(scores, target)

if result != -1:
    print("Positions:", result)
    print("Scores:", scores[result[0]], scores[result[1]])
else:
    print("No pair found")


# --------------------------------------------------
# Approach: Two pointers start at opposite ends.
# If sum is small, move left forward.
# If sum is large, move right backward.
# Time Complexity: O(n).
# Space Complexity: O(1).
# Edge Cases: Empty list, no pair, single element.
# Input must be sorted to move pointers correctly.
# --------------------------------------------------
