package res

import "list"

azurerm_purview_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_purview_account")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Atlas Kafka endpoint primary connection string.
		atlas_kafka_endpoint_primary_connection_string?: string

		// Atlas Kafka endpoint secondary connection string.
		atlas_kafka_endpoint_secondary_connection_string?: string

		// Configured in AWS to allow use of the role arn used for scanning.
		aws_external_id?: string

		// Catalog endpoint.
		catalog_endpoint?: string

		// Guardian endpoint.
		guardian_endpoint?: string
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether the Purview Account should create a managed Event Hub Namespace.
		managed_event_hub_enabled?: bool

		// The name which should be used for the new Resource Group where the Purview
		// Account creates the managed resources.
		managed_resource_group_name?: string

		// The name which should be used for this Purview Account.
		name!: string
		managed_resources?: [...close({
			event_hub_namespace_id?: string
			resource_group_id?:      string
			storage_account_id?:     string
		})]

		// Whether the Purview Account should be visible to the public network.
		public_network_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Scan endpoint.
		scan_endpoint?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
