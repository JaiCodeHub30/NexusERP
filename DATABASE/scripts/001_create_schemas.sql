SELECT
	schema_name
FROM information_schema.schemata
WHERE schema_name In
(
	'core',
	'inventory',
	'procurement',
	'sales',
	'finance',
	'audit'
)

ORDER BY schema_name;