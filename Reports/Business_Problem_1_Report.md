# Business Problem 1: Root Cause Analysis of Delivery Delays

## Business Context

An e-commerce company is experiencing a high number of delayed deliveries, resulting in customer dissatisfaction and potential revenue loss. The objective of this analysis is to identify the operational factors contributing to delivery delays and recommend data-driven improvements using SQL.

---

# Business Objective

- Measure the extent of delivery delays.
- Identify operational bottlenecks affecting delivery performance.
- Evaluate the impact of shipping modes on delivery efficiency.
- Quantify the business impact of delayed deliveries.
- Recommend actionable strategies to improve logistics performance.

---

# Investigation Summary

## Investigation 1 – Overall Delivery Performance

### Business Question

How severe is the delivery delay problem?

### Findings

- Total Order Items Analysed: **180,519**
- Delayed Deliveries: **98,977**
- Overall Late Delivery Rate: **54.83%**

### Business Interpretation

More than half of all deliveries are delayed, indicating that the issue is systemic rather than isolated. Delivery performance requires immediate operational attention.

---

## Investigation 2 – Shipping Mode Performance

### Business Question

Which shipping mode experiences the highest delay rate?

### Findings

| Shipping Mode | Delay Rate |
|--------------|-----------:|
| First Class | **95.32%** |
| Second Class | 76.63% |
| Same Day | 45.74% |
| Standard Class | 38.07% |

### Business Interpretation

First Class consistently fails to meet promised delivery timelines. Since customers choosing premium shipping expect faster delivery, this directly impacts customer satisfaction.

---

## Investigation 3 – Operational Impact

### Business Question

Which shipping mode contributes the highest number of delayed deliveries?

### Findings

- Standard Class generated **41,023 delayed deliveries**, accounting for approximately **41%** of all delayed orders.
- Delayed revenue associated with Standard Class exceeded **₹8.36 million**.

### Business Interpretation

Although First Class has the highest delay percentage, Standard Class has the greatest operational impact because it processes the highest shipment volume.

---

## Investigation 4 – Geographic Analysis

### Business Question

Are delivery delays concentrated in specific markets?

### Findings

Delay percentages across Europe, LATAM, Pacific Asia, Africa and USCA remain close to **54–55%**.

### Business Interpretation

The consistency across all markets indicates that delays are caused by company-wide logistics processes rather than region-specific issues.

---

## Investigation 5 – Shipping Time Analysis

### Business Question

Do shipments exceed their planned delivery timelines?

### Findings

- First Class recorded a **100% SLA breach rate**.
- Second Class recorded the highest average delay duration (**1.99 days**).

### Business Interpretation

Premium shipping commitments are consistently missed, while Second Class customers experience the longest delivery delays.

---

# Root Cause Analysis

| Root Cause | Supporting Evidence |
|------------|--------------------|
| Unrealistic First Class delivery commitments | 95.32% delayed deliveries and 100% SLA breaches |
| High shipment volume in Standard Class | 41,023 delayed deliveries and ₹8.36M delayed revenue |
| System-wide logistics inefficiencies | Similar delay percentages across all markets |
| Longer transit time in Second Class | Highest average delay duration of 1.99 days |

---

# Business Impact

- Approximately **98,977 deliveries** were delayed.
- More than **₹8.36 million** of revenue was associated with delayed Standard Class deliveries.
- Premium shipping commitments are frequently missed, increasing the risk of poor customer experience.
- Delivery delays are observed across all major markets, indicating systemic operational inefficiencies.

---

# Recommendations

## High Priority

- Improve Standard Class logistics operations by optimizing warehouse processing and carrier allocation.
- Reassess First Class delivery commitments and redesign delivery SLAs based on operational capacity.

## Medium Priority

- Reduce transit time for Second Class shipments through route optimization and carrier performance evaluation.
- Continuously monitor high-volume markets using operational KPIs.

---

# Executive Summary

- Analysed **180,519** order-item records to investigate delivery performance.
- Identified an overall **54.83% late delivery rate**, indicating a company-wide operational issue.
- Found that **First Class** had the highest delay rate (**95.32%**) and **100% SLA breaches**.
- Determined that **Standard Class** generated the highest number of delayed deliveries and the greatest delayed revenue because of its shipment volume.
- Observed that delay rates were consistent across all markets, suggesting systemic logistics inefficiencies.
- Recommended improving Standard Class operations, redesigning First Class SLAs, and reducing transit time in Second Class shipments.