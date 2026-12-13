package res

import "list"

azurerm_mssql_managed_instance_failover_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance_failover_group")
	close({
		read_write_endpoint_failover_policy!: matchN(1, [
			#read_write_endpoint_failover_policy,
			list.MaxItems(1) & list.MinItems(1) & [...#read_write_endpoint_failover_policy],
		])
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the Azure SQL Managed Instance which will be replicated using a
		// Managed Instance Failover Group.
		managed_instance_id!: string

		// The name which should be used for this Managed Instance Failover Group.
		name!: string

		// The ID of the Azure SQL Managed Instance which will be replicated to.
		partner_managed_instance_id!: string

		// Failover policy for the read-only endpoint.
		readonly_endpoint_failover_policy_enabled?: bool
		partner_region?: [...close({
			location?: string
			role?:     string
		})]

		// The local replication role of the Managed Instance Failover Group.
		role?: string

		// The type of the secondary Managed Instance.
		secondary_type?: string
	})

	#read_write_endpoint_failover_policy: close({
		// Applies only if `mode` is `Automatic`. The grace period in minutes before
		// failover with data loss is attempted.
		grace_minutes?: number

		// The failover mode.
		mode!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
