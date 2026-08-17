# Flatcar Nebraska — Distribution Report Technical Spike

This is a small, project-specific prototype prepared for the CNCF/LFX 2026 Term 3
" Nebraska Reporting & Metrics Uplift" project.

## Goal

Demonstrate the first proposed area end-to-end at prototype level:

database query -> distribution data -> dashboard-ready JSON -> UI visualization.

The upstream mentorship issue says the distribution report should surface information
Nebraska already records, such as OEM/platform, and carry it from database query to
dashboard and/or exported metric.

## Upstream references

- Mentorship proposal: https://github.com/cncf/mentoring/issues/2011
- Flatcar tracking issue: https://github.com/flatcar/Flatcar/issues/2239
- Nebraska repository: https://github.com/flatcar/nebraska
- Related current investigation: https://github.com/flatcar/nebraska/issues/1454

## What is implemented here

1. `sql/oem_distribution.sql`
   - group-level OEM distribution query
   - excludes fake instance IDs using the same pattern used by Nebraska
   - uses Nebraska's existing "recent check-in" concept
   - returns count + percentage, ready for an API response

2. `prototype/index.html`
   - dashboard mock consuming the sample API response
   - shows distribution counts and percentages
   - intentionally keeps the UI simple so the focus is on the data path

3. `docs/analysis.md`
   - maps the prototype to the real Nebraska code paths
   - records implementation questions to confirm with maintainers

## Important

This is a technical spike, not an upstream PR. Do not describe it as an upstream
contribution unless you submit it and the project accepts it.

Suggested next step:
- run the SQL against a local Nebraska database, or
- implement the query in Nebraska's existing `dbreads` layer and add tests.
