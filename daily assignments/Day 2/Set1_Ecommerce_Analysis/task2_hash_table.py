
import time

class HashTable:
    def __init__(self, size):
        self.size = size
        self.table = [[] for i in range(size)]

    def hash_function(self, key):
        return key % self.size

    def insert(self, key, value):
        index = self.hash_function(key)
        self.table[index].append((key, value))

    def search(self, key):
        index = self.hash_function(key)

        for k, v in self.table[index]:
            if k == key:
                return v

        return None


# Demonstrating collision
ht = HashTable(10)

ht.insert(101, "Laptop")
ht.insert(111, "Mobile")
ht.insert(121, "Keyboard")

print("Collision Demonstration:")
print("Index 1:", ht.table[1])

print("\nSearching SKU 111:")
print(ht.search(111))


# Comparing 100,000 SKUs
custom_table = HashTable(1009)
built_in = {}

for i in range(100000, 200000):
    custom_table.insert(i, "Product" + str(i))
    built_in[i] = "Product" + str(i)


# Custom Hash Table lookup
start = time.perf_counter()

for i in range(100000, 200000):
    custom_table.search(i)

custom_time = time.perf_counter() - start


# Built-in Dictionary lookup
start = time.perf_counter()

for i in range(100000, 200000):
    built_in.get(i)

dict_time = time.perf_counter() - start


print("\nLookup Performance:")
print("Custom Hash Table:", custom_time, "seconds")
print("Built-in Dictionary:", dict_time, "seconds")
