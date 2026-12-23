
def sliding_window(attendance, k):
    if k <= 0 or k > len(attendance):
        return None

    current_sum = sum(attendance[:k])
    max_sum = current_sum
    averages = [current_sum / k]

    for i in range(k, len(attendance)):
        current_sum += attendance[i]
        current_sum -= attendance[i-k]

        max_sum = max(max_sum, current_sum)
        averages.append(current_sum / k)

    return max_sum, averages


attendance = [80, 90, 70, 85, 95, 75, 100]

max_sum, averages = sliding_window(attendance, 3)

print("Maximum Total:", max_sum)
print("Maximum Average:", max_sum / 3)
print("Three-Day Averages:", [round(avg, 2) for avg in averages])


# --------------------------------------------------
# Approach: Calculate the first window sum.
# Add the next element and remove the previous element.
# Time Complexity: O(n).
# Space Complexity: O(n) for storing averages.
# Edge Cases: Empty list, invalid window size.
# --------------------------------------------------