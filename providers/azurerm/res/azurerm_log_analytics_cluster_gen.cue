package res

import "list"

azurerm_log_analytics_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_log_analytics_cluster")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The GUID of the cluster.
		cluster_id?: string
		id?:         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Log Analytics Cluster.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The capacity of the Log Analytics Cluster is specified in GB/day.
		size_gb?: number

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
