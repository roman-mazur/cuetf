package res

import "list"

azurerm_storage_account_table_properties: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account_table_properties")
	close({
		cors_rule?:      matchN(1, [#cors_rule, list.MaxItems(5) & [...#cors_rule]])
		hour_metrics?:   matchN(1, [#hour_metrics, list.MaxItems(1) & [...#hour_metrics]])
		logging?:        matchN(1, [#logging, list.MaxItems(1) & [...#logging]])
		minute_metrics?: matchN(1, [#minute_metrics, list.MaxItems(1) & [...#minute_metrics]])
		timeouts?:       #timeouts
		id?:             string

		// The ID of the Storage Account to set Table Properties on.
		storage_account_id!: string
	})

	#cors_rule: close({
		// A list of headers that are allowed to be a part of the cross-origin request.
		allowed_headers!: [...string]

		// A list of HTTP methods that are allowed to be executed by the origin.
		allowed_methods!: [...string]

		// A list of origin domains that will be allowed by CORS.
		allowed_origins!: [...string]

		// A list of response headers that are exposed to CORS clients.
		exposed_headers!: [...string]

		// The number of seconds the client should cache a preflight response.
		max_age_in_seconds!: number
	})

	#hour_metrics: close({
		// Whether metrics should generate summary statistics for called API operations.
		include_apis?: bool

		// The number of days that logs will be retained.
		retention_policy_days?: number

		// The version of storage analytics to configure.
		version!: string
	})

	#logging: close({
		// Whether all delete requests should be logged.
		delete!: bool

		// Whether all read requests should be logged.
		read!: bool

		// The number of days that logs will be retained.
		retention_policy_days?: number

		// The version of storage analytics to configure.
		version!: string

		// Whether all write requests should be logged.
		write!: bool
	})

	#minute_metrics: close({
		// Whether metrics should generate summary statistics for called API operations.
		include_apis?: bool

		// The number of days that logs will be retained.
		retention_policy_days?: number

		// The version of storage analytics to configure.
		version!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
