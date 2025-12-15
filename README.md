**Supply Chain Risk \& Demand Analytics**

**Overview**:

This project analyzes supply chain data to identify supplier risks, logistics delays, and product demand patterns using SQL and Power BI. It simulates a real-world supply chain environment and demonstrates end-to-end data analytics, from data generation to visualization.





**Dataset**:



Synthetic data generated using Python.

Suppliers: 2,000

Products: 5,000

Supply Chain Events: 25,000

Demand Records: 20,000





**Tables:**



suppliers (supplier\_id, supplier\_name, country, reliability\_score)



products (product\_id, product\_name, category)



supply\_chain\_events (event\_id, supplier\_id, product\_id, delay\_days, transportation\_mode)



sales\_demand (demand\_id, product\_id, month, demand\_units)



risk\_scores (supplier\_id, risk\_level)





**Risk Score Logic:**



Supplier risk is calculated using average delivery delays:

HIGH: ≥ 10 days

MEDIUM: 5–9 days

LOW: < 5 days

Implemented using SQL aggregation and CASE logic.





**Analytics:**



SQL queries analyze:



* Supplier delay performance
* Country-wise risk distribution
* Transportation mode efficiency
* Demand vs delay relationship
* Critical products with multiple high-risk suppliers





**Power BI Dashboard:**



An interactive Power BI dashboard was created with:



* Executive overview KPIs
* Supplier risk analysis
* Demand and delay insights
* Logistics performance visuals
* Critical product identification





**Tools:**



SQL (MySQL)

Python (Pandas)

Power BI Desktop

Learnings

Relational database design

Advanced SQL analytics

Large dataset handling

Business-focused dashboard design





**Author:**

Narayani Likhitkar

