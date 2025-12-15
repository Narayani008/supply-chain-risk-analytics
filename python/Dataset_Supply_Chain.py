import pandas as pd
import random

random.seed(42) #Fixes the randomness so that every time you run the script, the same data is generated

suppliers = []
products = []
events = []
demand = []

# Suppliers
for i in range(1, 2001):
    suppliers.append([
        i,
        f"Supplier_{i}",
        random.choice(["India", "USA", "Brazil", "Germany", "China"]),
        random.randint(50, 95)
    ])

# Products
for i in range(1, 5001):
    products.append([
        i,
        f"Product_{i}",
        random.choice(["Fruits", "Vegetables", "Grains"])
    ])

# Supply chain events
for i in range(1, 25001):
    events.append([
        i,
        random.randint(1, 2000), #Randomly assigns a supplier to each event (many to one relationship)
        random.randint(1, 5000), #Randomly assigns a product
        random.randint(0, 15),   #Delay days from 0 to 15
        random.choice(["Road", "Sea", "Air"])
    ])

# Demand data
months = ["Jan","Feb","Mar","Apr","May","Jun"] #Enables time-series analysis
for i in range(1, 20001):
    demand.append([
        i,
        random.randint(1, 5000),
        random.choice(months),
        random.randint(500, 5000) #Random demand volume
    ])

pd.DataFrame(suppliers, columns=[
    "supplier_id","supplier_name","country","reliability_score"
]).to_csv("../data/suppliers.csv", index=False)

pd.DataFrame(products, columns=[
    "product_id","product_name","category"
]).to_csv("../data/products.csv", index=False)

pd.DataFrame(events, columns=[
    "event_id","supplier_id","product_id","delay_days","transportation_mode"
]).to_csv("../data/supply_chain_events.csv", index=False)

pd.DataFrame(demand, columns=[
    "demand_id","product_id","month","demand_units"
]).to_csv("../data/sales_demand.csv", index=False)

print("Dataset generated successfully")
