package res

import "list"

azurerm_mssql_failover_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_failover_group")
	close({
		partner_server!: matchN(1, [#partner_server, list.MinItems(1) & [...#partner_server]])
		read_write_endpoint_failover_policy!: matchN(1, [
			#read_write_endpoint_failover_policy,
			list.MaxItems(1) & list.MinItems(1) & [...#read_write_endpoint_failover_policy],
		])
		timeouts?: #timeouts

		// A set of database names to include in the failover group.
		databases?: [...string]
		id?:        string

		// The name of the Failover Group.
		name!: string

		// Whether failover is enabled for the readonly endpoint.
		readonly_endpoint_failover_policy_enabled?: bool

		// The ID of the primary SQL Server on which to create the failover group.
		server_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#partner_server: close({
		// The ID of a partner SQL server to include in the failover group.
		id!: string

		// The Azure Region in which the resource exists.
		location?: string

		// The replication role of the partner server.
		role?: string
	})

	#read_write_endpoint_failover_policy: close({
		// The grace period in minutes, before failover with data loss is attempted for
		// the read-write endpoint.
		grace_minutes?: number

		// The failover policy of the read-write endpoint for the failover group.
		mode!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
