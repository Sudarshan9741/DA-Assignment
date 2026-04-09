"""Convert integer minutes into a human-readable hours/minutes string."""

minutes = int(input("Enter minutes: "))

hours = minutes // 60
remaining_minutes = minutes % 60

print(hours, "hours", remaining_minutes, "minutes")
