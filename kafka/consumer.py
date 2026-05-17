from kafka import KafkaConsumer
import json
import csv
import os

consumer = KafkaConsumer(
    'retail-orders',
    bootstrap_servers='localhost:9092',
    auto_offset_reset='earliest',
    value_deserializer=lambda x: json.loads(x.decode('utf-8'))
)

output_file = "retail_orders.csv"

file_exists = os.path.isfile(output_file)

print("Consumer started...\n")

with open(output_file, "a", newline='', encoding='utf-8') as f:

    writer = csv.writer(f)

    # Write header only once
    if not file_exists:
        writer.writerow([
            "order_id",
            "customer_name",
            "city",
            "product",
            "amount"
        ])

    for message in consumer:

        data = message.value

        writer.writerow([
            data["order_id"],
            data["customer_name"],
            data["city"],
            data["product"],
            data["amount"]
        ])

        # Force immediate disk write
        f.flush()

        print(data)