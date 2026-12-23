daily_attendance = [20, 18, 22, 19, 21]
def running_attendance(attendance):
    new_attendance = []
    total = 0
    for i in range(len(attendance)):
        total += attendance[i]
        new_attendance.append(total)
    return new_attendance
print(running_attendance(daily_attendance))