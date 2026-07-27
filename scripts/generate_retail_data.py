import pandas as pd
import numpy as np
import random
import os
from faker import Faker
from datetime import datetime, timedelta


# ============================================
# SETTINGS
# ============================================

fake = Faker("en_GB")

random.seed(42)
np.random.seed(42)


BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

OUTPUT_PATH = os.path.join(
    BASE_DIR,
    "data",
    "raw"
)

os.makedirs(
    OUTPUT_PATH,
    exist_ok=True
)


# ============================================
# REFERENCE DATA
# ============================================

regions = [
    "London",
    "South East",
    "South West",
    "West Midlands",
    "East Midlands",
    "North West",
    "North East",
    "Yorkshire & Humber",
    "Scotland",
    "Wales"
]


cities = [
    "London",
    "Birmingham",
    "Manchester",
    "Liverpool",
    "Leeds",
    "Sheffield",
    "Bristol",
    "Coventry",
    "Nottingham",
    "Glasgow",
    "Cardiff",
    "Newcastle"
]


categories = {
    "Electronics": [
        "Phones",
        "Computers",
        "Accessories"
    ],

    "Clothing": [
        "Men",
        "Women",
        "Children"
    ],

    "Groceries": [
        "Food",
        "Drinks",
        "Household"
    ],

    "Home": [
        "Furniture",
        "Kitchen",
        "Decoration"
    ],

    "Health & Beauty": [
        "Skincare",
        "Healthcare",
        "Personal Care"
    ],

    "Sports": [
        "Fitness",
        "Outdoor",
        "Equipment"
    ],

    "Toys": [
        "Games",
        "Educational",
        "Kids"
    ]
}


brands = [
    "Samsung",
    "Apple",
    "Nike",
    "Adidas",
    "Sony",
    "Philips",
    "Bosch",
    "BritMart"
]


suppliers = [
    "UK Distribution Ltd",
    "Premier Supplies",
    "Global Retail Partners",
    "Northern Wholesale"
]


# ============================================
# CUSTOMERS
# ============================================

def generate_customers():

    data = []

    loyalty = [
        "Bronze",
        "Silver",
        "Gold",
        "Platinum"
    ]

    for i in range(1,20001):

        data.append({

            "customer_id":
                f"C{i:05}",

            "first_name":
                fake.first_name(),

            "last_name":
                fake.last_name(),

            "gender":
                random.choice(
                    [
                        "Male",
                        "Female"
                    ]
                ),

            "date_of_birth":
                fake.date_of_birth(
                    minimum_age=18,
                    maximum_age=85
                ),

            "email":
                fake.email(),

            "phone":
                fake.phone_number(),

            "city":
                random.choice(cities),

            "region":
                random.choice(regions),

            "postcode":
                fake.postcode(),

            "join_date":
                fake.date_between(
                    datetime(2019,1,1),
                    datetime(2025,1,1)
                ),

            "loyalty_tier":
                random.choices(
                    loyalty,
                    weights=[
                        60,
                        25,
                        10,
                        5
                    ]
                )[0]
        })


    df = pd.DataFrame(data)

    df.to_csv(
        f"{OUTPUT_PATH}/customers.csv",
        index=False
    )

    print("Customers completed")


# ============================================
# PRODUCTS
# ============================================

def generate_products():

    data=[]

    for i in range(1,2001):

        category=random.choice(
            list(categories.keys())
        )


        cost=round(
            random.uniform(5,150),
            2
        )

        price=round(
            cost * random.uniform(1.2,2.5),
            2
        )


        data.append({

            "product_id":
                f"P{i:04}",

            "product_name":
                fake.word().title()
                +" "
                +category,

            "category":
                category,

            "subcategory":
                random.choice(
                    categories[category]
                ),

            "brand":
                random.choice(brands),

            "supplier":
                random.choice(suppliers),

            "cost_price":
                cost,

            "selling_price":
                price
        })


    pd.DataFrame(data).to_csv(
        f"{OUTPUT_PATH}/products.csv",
        index=False
    )


    print("Products completed")


# ============================================
# STORES
# ============================================

def generate_stores():

    data=[]

    for i in range(1,61):

        data.append({

            "store_id":
                f"S{i:03}",

            "store_name":
                f"BritMart {i}",

            "city":
                random.choice(cities),

            "region":
                random.choice(regions),

            "store_type":
                random.choice(
                    [
                        "Superstore",
                        "Express",
                        "Retail"
                    ]
                ),

            "opening_date":
                fake.date_between(
                    datetime(2005,1,1),
                    datetime(2024,1,1)
                )
        })


    pd.DataFrame(data).to_csv(
        f"{OUTPUT_PATH}/stores.csv",
        index=False
    )


    print("Stores completed")


# ============================================
# SALES REPS
# ============================================

def generate_sales_reps():

    data=[]

    for i in range(1,151):

        data.append({

            "sales_rep_id":
                f"SR{i:03}",

            "full_name":
                fake.name(),

            "region":
                random.choice(regions),

            "hire_date":
                fake.date_between(
                    datetime(2015,1,1),
                    datetime(2025,1,1)
                )

        })


    pd.DataFrame(data).to_csv(
        f"{OUTPUT_PATH}/sales_reps.csv",
        index=False
    )


    print("Sales reps completed")


# ============================================
# ORDERS
# ============================================

def generate_orders():

    data=[]


    for i in range(1,120001):

        order_date=fake.date_between(
            datetime(2023,1,1),
            datetime(2025,12,31)
        )


        data.append({

            "order_id":
                f"O{i:06}",

            "customer_id":
                f"C{random.randint(1,20000):05}",

            "store_id":
                f"S{random.randint(1,60):03}",

            "sales_rep_id":
                f"SR{random.randint(1,150):03}",

            "order_date":
                order_date,

            "payment_method":
                random.choice(
                    [
                        "Debit Card",
                        "Credit Card",
                        "Cash",
                        "Apple Pay",
                        "PayPal"
                    ]
                ),

            "delivery_method":
                random.choice(
                    [
                        "Home Delivery",
                        "Click & Collect",
                        "In Store"
                    ]
                ),

            "order_status":
                random.choices(
                    [
                        "Completed",
                        "Cancelled",
                        "Refunded"
                    ],
                    weights=[
                        85,
                        10,
                        5
                    ]
                )[0]
        })


    pd.DataFrame(data).to_csv(
        f"{OUTPUT_PATH}/orders.csv",
        index=False
    )


    print("Orders completed")


# ============================================
# ORDER ITEMS
# ============================================

def generate_order_items():

    products=pd.read_csv(
        f"{OUTPUT_PATH}/products.csv"
    )


    items=[]


    for order_id in range(1,120001):

        number=random.randint(1,5)


        selected=products.sample(number)


        for _,row in selected.iterrows():

            quantity=random.randint(1,4)

            discount=random.choice(
                [
                    0,
                    0,
                    5,
                    10,
                    15
                ]
            )


            sales_amount=(
                row.selling_price
                *
                quantity
                *
                (1-discount/100)
            )


            profit=(
                sales_amount
                -
                (row.cost_price*quantity)
            )


            items.append({

                "order_item_id":
                    len(items)+1,

                "order_id":
                    f"O{order_id:06}",

                "product_id":
                    row.product_id,

                "quantity":
                    quantity,

                "discount":
                    discount,

                "sales_amount":
                    round(
                        sales_amount,
                        2
                    ),

                "profit":
                    round(
                        profit,
                        2
                    )

            })


    pd.DataFrame(items).to_csv(
        f"{OUTPUT_PATH}/order_items.csv",
        index=False
    )


    print("Order items completed")


# ============================================
# RETURNS
# ============================================

def generate_returns():

    orders=pd.read_csv(
        f"{OUTPUT_PATH}/orders.csv"
    )


    completed=orders[
        orders.order_status=="Completed"
    ]


    returns=[]


    sample=completed.sample(
        frac=0.15,
        random_state=42
    )


    for i,(_,row) in enumerate(sample.iterrows(),1):

        returns.append({

            "return_id":
                f"R{i:05}",

            "order_id":
                row.order_id,

            "return_date":
                fake.date_between(
                    datetime(2023,1,1),
                    datetime(2025,12,31)
                ),

            "reason":
                random.choice(
                    [
                        "Damaged item",
                        "Wrong item",
                        "Late delivery",
                        "Changed mind",
                        "Faulty product"
                    ]
                )
        })


    pd.DataFrame(returns).to_csv(
        f"{OUTPUT_PATH}/returns.csv",
        index=False
    )


    print("Returns completed")


# ============================================
# RUN SCRIPT
# ============================================

if __name__=="__main__":

    generate_customers()

    generate_products()

    generate_stores()

    generate_sales_reps()

    generate_orders()

    generate_order_items()

    generate_returns()


    print(
        "\nRetail dataset generation completed successfully!"
    )