package res

import "list"

azurerm_spring_cloud_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_connection")
	close({
		authentication!: matchN(1, [#authentication, list.MaxItems(1) & list.MinItems(1) & [...#authentication]])
		secret_store?:   matchN(1, [#secret_store, list.MaxItems(1) & [...#secret_store]])
		timeouts?:       #timeouts
		client_type?:    string

		// The name of the service connection.
		name!: string
		id?:   string

		// The ID of the data source Spring Cloud.
		spring_cloud_id!: string

		// The ID of the target resource. Possible target resources are `Postgres`,
		// `PostgresFlexible`, `Mysql`, `Sql`, `Redis`, `RedisEnterprise`,
		// `CosmosCassandra`, `CosmosGremlin`, `CosmosMongo`, `CosmosSql`,
		// `CosmosTable`, `StorageBlob`, `StorageQueue`, `StorageFile`, `StorageTable`,
		// `AppConfig`, `EventHub`, `ServiceBus`, `SignalR`, `WebPubSub`,
		// `ConfluentKafka`. The integration guide can be found
		// [here](https://learn.microsoft.com/azure/service-connector/how-to-integrate-postgres).
		target_resource_id!: string
		vnet_solution?:      string
	})

	#authentication: close({
		// Service Principal certificate for `servicePrincipal` auth.
		certificate?: string

		// Client ID for `userAssignedIdentity` or `servicePrincipal` auth. When `type`
		// is set to `userAssignedIdentity`, `client_id` and `subscription_id` should
		// be either both specified or both not specified.
		client_id?: string

		// Username or account name for secret auth. `name` and `secret` should be
		// either both specified or both not specified when `type` is set to `secret`.
		name?: string

		// Principal ID for `servicePrincipal` auth.
		principal_id?: string

		// Password or account key for secret auth. `secret` and `name` should be either
		// both specified or both not specified when `type` is set to `secret`.
		secret?: string

		// Subscription ID for `userAssignedIdentity`. `subscription_id` and `client_id`
		// should be either both specified or both not specified.
		subscription_id?: string

		// The authentication type.
		type!: string
	})

	#secret_store: close({
		// The Key Vault ID to store secret.
		key_vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
