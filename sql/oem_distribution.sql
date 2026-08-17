-- Nebraska OEM/platform distribution report
--
-- Parameters:
--   $1 = group ID
--   $2 = active-window interval, e.g. '1 day'
--
-- The query follows the existing Nebraska reporting conventions:
--   * instance_application carries group_id and last_check_for_updates
--   * instance carries OEM
--   * fake UUID-shaped instance IDs are excluded
--
-- Maintainer decision to confirm:
--   whether the production metric/report should be group-scoped or fleet-wide.

WITH distribution AS (
    SELECT
        COALESCE(NULLIF(i.oem, ''), 'unknown') AS oem,
        COUNT(DISTINCT i.id) AS instances
    FROM instance_application ia
    INNER JOIN instance i ON i.id = ia.instance_id
    WHERE ia.group_id = $1
      AND ia.last_check_for_updates > now() AT TIME ZONE 'utc' - interval $2
      AND (
          i.id IS NULL
          OR i.id NOT LIKE '{________-____-____-____-____________}'
      )
    GROUP BY COALESCE(NULLIF(i.oem, ''), 'unknown')
)
SELECT
    oem,
    instances,
    ROUND(
        instances * 100.0 / NULLIF(SUM(instances) OVER (), 0),
        2
    ) AS percentage
FROM distribution
ORDER BY instances DESC, oem ASC;
