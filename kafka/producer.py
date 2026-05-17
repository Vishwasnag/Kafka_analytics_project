from kafka import KafkaProducer
from faker import Faker
import json
import random
import time

fake = Faker()

producer = KafkaProducer(
    bootstrap_servers='localhost:9092',
    value_serializer=lambda v: json.dumps(v).encode('utf-8')
)

print("Producer started...\n")

while True:

    order = {
        "order_id": random.randint(1000, 9999),
        "customer_name": fake.name(),
        "city": fake.city(),
        "product": random.choice([
            "Laptop",
            "Phone",
            "Shoes",
            "Watch",
            "Headphones",
            "Furniture",
            "Clothing"
        ]),
        "amount": random.randint(100, 5000)
    }

    producer.send(
        'retail-orders',
        value=order
    )

    print("Sent:", order)

    time.sleep(2)