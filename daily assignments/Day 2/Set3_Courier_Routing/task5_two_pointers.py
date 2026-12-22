
def is_palindrome(route):
    cleaned = ""

    for char in route:
        if char.isalnum():
            cleaned += char.upper()

    left = 0
    right = len(cleaned) - 1

    while left < right:
        if cleaned[left] != cleaned[right]:
            return False

        left += 1
        right -= 1

    return True


route1 = "H1-H2-H3-H2-H1"
route2 = "H1-H2-H3-H4"
route3 = "H1, h2, H1"
route4 = "H1 -> H2 -> H1"

print("Route 1:", is_palindrome(route1))
print("Route 2:", is_palindrome(route2))
print("Route 3:", is_palindrome(route3))
print("Route 4:", is_palindrome(route4))

print("\nEmpty Input Test:")
print(is_palindrome(""))

print("\nSingle Hub Test:")
print(is_palindrome("H1"))
