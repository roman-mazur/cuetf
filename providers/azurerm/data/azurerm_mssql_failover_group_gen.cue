package data

azurerm_mssql_failover_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_failover_group")
	close({
		timeouts?: #timeouts

		// A set of database names in the Failover Group.
		databases?: [...string]
		id?:        string

		// The name of the Failover Group.
		name!: string

		// Whether failover is enabled for the readonly endpoint.
		readonly_endpoint_failover_policy_enabled?: bool
		partner_server?: [...close({
			id?:       string
			location?: string
			role?:     string
		})]

		// The ID of the primary SQL Server where the Failover Group exists.
		server_id!: string
		read_write_endpoint_failover_policy?: [...close({
			grace_minutes?: number
			mode?:          string
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
