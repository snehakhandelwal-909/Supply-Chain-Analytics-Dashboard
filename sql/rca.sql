/*===========================================================

BUSINESS PROBLEM 1

ROOT CAUSE ANALYSIS OF DELIVERY DELAYS

Business Context

Customer complaints regarding delayed deliveries
have increased.

Management wants to identify operational bottlenecks
responsible for delivery delays.

===========================================================*/
/*
Investigation 1

Question

How many deliveries are delayed?

Purpose

Measure the scale of the problem before looking
for root causes.
*/

SELECT

delivery_status,

COUNT(*) AS total_orders,

ROUND(COUNT(*)*100/
(SELECT COUNT(*) FROM orders),2) AS percentage

FROM orders

GROUP BY delivery_status

ORDER BY total_orders DESC;

/*
Investigation 2

Question

Which shipping mode has the highest
late delivery percentage?

Purpose

Identify whether logistics mode
is responsible for delays.
*/

SELECT

shipping_mode,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY shipping_mode

ORDER BY delay_percentage DESC;

/*
Investigation 3

Question

Which markets experience
the highest delivery delays?

Purpose

Find geographical bottlenecks.
*/

SELECT

market,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY market

ORDER BY delay_percentage DESC;

/*
Investigation 4

Question

Which states have the highest
late delivery percentage?

Purpose

Identify states requiring
operational attention.
*/

SELECT

order_state,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY order_state

HAVING total_orders>100

ORDER BY delay_percentage DESC

LIMIT 15;

/*
Investigation 5

Question

Which product categories
experience higher delay rates?

Purpose

Determine whether certain products
are operationally difficult.
*/

SELECT

category_name,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY category_name

ORDER BY delay_percentage DESC;

/*
Investigation 6

Question

Is the actual shipping duration
greater than the planned duration?

Purpose

Identify whether delays occur because
planned SLAs are not being achieved.
*/

SELECT

shipping_mode,

ROUND(

AVG(schedule_shipping_days)

,2)

AS planned_days,

ROUND(

AVG(real_shipping_days)

,2)

AS actual_days,

ROUND(

AVG(real_shipping_days)
-
AVG(schedule_shipping_days)

,2)

AS average_delay

FROM orders

GROUP BY shipping_mode

ORDER BY average_delay DESC;

/*
Investigation 7

Question

Which Market + Shipping Mode
combination performs worst?

Purpose

Pinpoint operational bottlenecks.
*/

SELECT

market,

shipping_mode,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY

market,

shipping_mode

HAVING total_orders>500

ORDER BY delay_percentage DESC;

/*
Investigation 8

Question

Which Market + Category combinations
contribute the highest number
of delayed deliveries?

Purpose

Prioritize improvement efforts.
*/

SELECT

market,

category_name,

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS delay_percentage

FROM orders

GROUP BY

market,

category_name

HAVING total_orders>300

ORDER BY

delayed_orders DESC,

delay_percentage DESC;

/*
Executive KPI

Overall Late Delivery Percentage
*/

SELECT

COUNT(*) total_orders,

SUM(late_delivery_risk) delayed_orders,

ROUND(

SUM(late_delivery_risk)*100/
COUNT(*)

,2)

AS company_delay_percentage

FROM orders;

/*
Question

Which shipping modes account for
the highest absolute number
of delayed deliveries?

Purpose

Operational prioritization.
*/

SELECT

shipping_mode,

SUM(late_delivery_risk) delayed_orders

FROM orders

GROUP BY shipping_mode

ORDER BY delayed_orders DESC;

/*===========================================================
INVESTIGATION 11

Business Question:
How often does each shipping mode fail to meet its promised
delivery timeline (SLA)?

Business Importance:
Customers choose shipping modes based on promised delivery
times. Measuring SLA breach percentage helps identify
which shipping mode consistently fails to meet expectations.

Expected Outcome:
Identify shipping modes with the highest SLA violation rates.
===========================================================*/
SELECT
    shipping_mode,
    COUNT(*) AS total_orders,
    SUM(CASE
            WHEN real_shipping_days > schedule_shipping_days
            THEN 1
            ELSE 0
        END) AS sla_breaches,
    ROUND(
        SUM(CASE
                WHEN real_shipping_days > schedule_shipping_days
                THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
        2
    ) AS breach_percentage
FROM orders
GROUP BY shipping_mode
ORDER BY breach_percentage DESC;

/*===========================================================
INVESTIGATION 12

Business Question:
By how many days are deliveries delayed on average for each
shipping mode?

Business Importance:
Knowing that a shipment is delayed is useful, but understanding
the average delay duration helps quantify the severity of
operational inefficiencies.

Expected Outcome:
Measure average delay duration for every shipping mode.
===========================================================*/
SELECT
    shipping_mode,
    ROUND(AVG(real_shipping_days - schedule_shipping_days),2)
        AS avg_days_delayed,
    MAX(real_shipping_days - schedule_shipping_days)
        AS maximum_delay_days
FROM orders
GROUP BY shipping_mode
ORDER BY avg_days_delayed DESC;

/*===========================================================
INVESTIGATION 13

Business Question:
Which shipping modes contribute the highest number of delayed
orders?

Business Importance:
Delay percentage alone can be misleading. Management should
prioritize shipping modes responsible for the largest number
of delayed orders because fixing them creates the greatest
operational impact.

Expected Outcome:
Identify where improvement efforts should be focused first.
===========================================================*/
SELECT
    shipping_mode,
    COUNT(*) AS total_orders,
    SUM(late_delivery_risk) AS delayed_orders,
    ROUND(
        SUM(late_delivery_risk) * 100.0 /
        SUM(SUM(late_delivery_risk)) OVER (),
        2
    ) AS contribution_to_total_delays
FROM orders
GROUP BY shipping_mode
ORDER BY delayed_orders DESC;

/*===========================================================
INVESTIGATION 14

Business Question:
How much revenue is handled by each shipping mode?

Business Importance:
Delays in premium shipping modes carrying high-value orders
can have a greater financial and customer satisfaction impact.

Expected Outcome:
Identify which shipping modes transport the highest revenue.
===========================================================*/
SELECT
    shipping_mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales),2) AS total_revenue,
    ROUND(AVG(sales),2) AS average_order_value
FROM orders
GROUP BY shipping_mode
ORDER BY total_revenue DESC;
/*===========================================================
INVESTIGATION 15

Business Question:
How much revenue is associated with delayed deliveries?

Business Importance:
This estimates the business value at risk due to operational
delays. Higher affected revenue indicates a greater financial
and customer experience impact.

Expected Outcome:
Estimate revenue impacted by delayed deliveries across
shipping modes.
===========================================================*/
SELECT
    shipping_mode,
    COUNT(*) AS delayed_orders,
    ROUND(SUM(sales),2) AS affected_revenue,
    ROUND(AVG(sales),2) AS average_order_value
FROM orders
WHERE late_delivery_risk = 1
GROUP BY shipping_mode
ORDER BY affected_revenue DESC;
/*===========================================================
INVESTIGATION 16

Business Question:
Which Market + Shipping Mode combination contributes the
highest delayed revenue?

Business Importance:
Not all delays have the same business impact. Delays affecting
high-revenue shipments should be prioritized over delays on
low-value shipments.

Expected Outcome:
Identify the highest-value operational bottlenecks where
improving delivery performance would have the greatest
business impact.
===========================================================*/
SELECT
    market,
    shipping_mode,
    COUNT(*) AS delayed_orders,
    ROUND(SUM(sales),2) AS delayed_revenue,
    ROUND(AVG(sales),2) AS average_order_value
FROM orders
WHERE late_delivery_risk = 1
GROUP BY market, shipping_mode
HAVING delayed_orders > 500
ORDER BY delayed_revenue DESC;

/*
===========================================================
INVESTIGATION 17

Business Question:
Which shipping mode performs best within each market?

Business Importance:
Benchmark the lowest delay rate in every market to identify
operational practices that could be replicated across other
shipping modes.

Expected Outcome:
Identify the most reliable shipping mode for each market.
===========================================================
*/

SELECT
    market,
    shipping_mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(late_delivery_risk) * 100.0 / COUNT(*), 2) AS delay_percentage
FROM orders
GROUP BY market, shipping_mode
ORDER BY market, delay_percentage;