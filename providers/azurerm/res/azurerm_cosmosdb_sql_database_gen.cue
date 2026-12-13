package res

import "list"

azurerm_cosmosdb_sql_database: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_sql_database")
	close({
		autoscale_settings?: matchN(1, [#autoscale_settings, list.MaxItems(1) & [...#autoscale_settings]])
		timeouts?:           #timeouts

		// The name of the Cosmos DB SQL Database to create the table within.
		account_name!: string
		id?:           string

		// The name of the Cosmos DB SQL Database.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The throughput of SQL database (RU/s). The minimum value is `400`. This must
		// be set upon database creation otherwise it cannot be updated without a
		// manual terraform destroy-apply. Do not set when `azurerm_cosmosdb_account`
		// is configured with `EnableServerless` capability.
		throughput?: number
	})

	#autoscale_settings: close({
		// The maximum throughput (RU/s).
		max_throughput?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
