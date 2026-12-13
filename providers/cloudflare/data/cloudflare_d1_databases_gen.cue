package data

cloudflare_d1_databases: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_d1_databases")
	close({
		// Account identifier tag.
		account_id?: string

		// Comma-separated list of fields to include for each database. When omitted,
		// every field except `recommendation_count` is returned.
		fields?: [...string]

		// Max items to fetch, default: 1000
		max_items?: number

		// a database name to search for.
		name?: string

		// The items returned by the data source
		result?: matchN(1, [close({
			// Specifies the timestamp the resource was created as an ISO8601 string.
			created_at?: string

			// The D1 database's size, in bytes.
			file_size?: number

			// D1 database identifier (UUID).
			id?: string

			// Specify the location to restrict the D1 database to run and store data. If
			// this option is present, the location hint is ignored.
			// Available values: "eu", "fedramp", "us".
			jurisdiction?: string

			// D1 database name.
			name?: string

			// Number of current index recommendations for the database. To list them, use
			// `GET /accounts/{account_id}/d1/insights/recommendations?database_id={database_id}`.
			//
			// Only returned when requested with `fields`. Left out of every database when D1 Insights
			// is turned off for the account, or when the count is unavailable, so a missing value
			// means unknown, not `0`.
			recommendation_count?: number

			// D1 database identifier (UUID).
			uuid?:    string
			version?: string
		}), [...close({
			// Specifies the timestamp the resource was created as an ISO8601 string.
			created_at?: string

			// The D1 database's size, in bytes.
			file_size?: number

			// D1 database identifier (UUID).
			id?: string

			// Specify the location to restrict the D1 database to run and store data. If
			// this option is present, the location hint is ignored.
			// Available values: "eu", "fedramp", "us".
			jurisdiction?: string

			// D1 database name.
			name?: string

			// Number of current index recommendations for the database. To list them, use
			// `GET /accounts/{account_id}/d1/insights/recommendations?database_id={database_id}`.
			//
			// Only returned when requested with `fields`. Left out of every database when D1 Insights
			// is turned off for the account, or when the count is unavailable, so a missing value
			// means unknown, not `0`.
			recommendation_count?: number

			// D1 database identifier (UUID).
			uuid?:    string
			version?: string
		})]])
	})
}
