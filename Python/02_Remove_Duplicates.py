"""Remove duplicate characters from a string while preserving order."""

text = input("Enter a string: ")

result = ""

for ch in text:
    if ch not in result:
        result += ch

print(result)

