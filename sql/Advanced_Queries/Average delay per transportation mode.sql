SELECT transportation_mode, AVG(delay_days) AS avg_delay
FROM supply_chain_events
GROUP BY transportation_mode
ORDER BY avg_delay DESC;
