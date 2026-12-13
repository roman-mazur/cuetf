package res

azurerm_analysis_services_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_analysis_services_server")
	close({
		ipv4_firewall_rule?: matchN(1, [#ipv4_firewall_rule, [...#ipv4_firewall_rule]])
		timeouts?:           #timeouts

		// List of email addresses of admin users.
		admin_users?: [...string]

		// URI and SAS token for a blob container to store backups.
		backup_blob_container_uri?: string
		id?:                        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Analysis Services Server. Only lowercase Alphanumeric
		// characters allowed, starting with a letter.
		name!: string

		// Whether the Power BI service is allowed to access.
		power_bi_service_enabled?: bool

		// Controls how the read-write server is used in the query pool. If this value
		// is set to `All` then read-write servers are also used for queries. Otherwise
		// with `ReadOnly` these servers do not participate in query operations.
		querypool_connection_mode?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The full name of the Analysis Services Server.
		server_full_name?: string

		// SKU for the Analysis Services Server.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#ipv4_firewall_rule: close({
		// The name of the firewall rule.
		name!: string

		// End of the firewall rule range as IPv4 address.
		range_end!: string

		// Start of the firewall rule range as IPv4 address.
		range_start!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
