import csv


TARGET_PRODUCT_ID = "BKS-705"


def load_records(filename):
    records = []
    with open(filename, newline="", encoding="utf-8") as file:
        reader = csv.DictReader(file)
        for row in reader:
            records.append(row)
    return records


def sequential_search(records, target):
    comparisons = 0
    for record in records:
        comparisons += 1
        if record["product_id"] == target:
            return record, comparisons
    return None, comparisons


def binary_search(records, target):
    sorted_records = sorted(records, key=lambda row: row["product_id"])
    low = 0
    high = len(sorted_records) - 1
    comparisons = 0

    while low <= high:
        middle = (low + high) // 2
        comparisons += 1
        product_id = sorted_records[middle]["product_id"]

        if product_id == target:
            return sorted_records[middle], comparisons
        if product_id < target:
            low = middle + 1
        else:
            high = middle - 1

    return None, comparisons


def print_result(title, result, comparisons):
    print(title)
    print(f"Comparisons: {comparisons}")
    if result is None:
        print("Product not found")
    else:
        print(f"Customer: {result['customer_name']}")
        print(f"Product: {result['product_name']}")
        print(f"Category: {result['product_category']}")
        print(f"Amount: NGN {float(result['amount']):,.2f}")


records = load_records("bookshop_sales.csv")
sequential_result, sequential_count = sequential_search(records, TARGET_PRODUCT_ID)
binary_result, binary_count = binary_search(records, TARGET_PRODUCT_ID)

print("DTS 304 Campus Bookshop Search")
print(f"Total records: {len(records)}")
print(f"Target product ID: {TARGET_PRODUCT_ID}")
print()
print_result("Sequential Search", sequential_result, sequential_count)
print()
print_result("Binary Search", binary_result, binary_count)
