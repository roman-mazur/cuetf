package data

azurerm_mssql_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_mssql_server")
	close({
		timeouts?: #timeouts

		// The administrator login name of the Microsoft SQL Server.
		administrator_login?: string

		// Whether the Express Vulnerability Assessment Configuration is enabled.
		express_vulnerability_assessment_enabled?: bool

		// The fully qualified domain name of the Microsoft SQL Server.
		fully_qualified_domain_name?: string
		id?:                          string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of this Microsoft SQL Server.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A list of dropped restorable database IDs on the Microsoft SQL Server.
		restorable_dropped_database_ids?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Key Vault Key URI to be used as the `Customer Managed Key` (CMK/BYOK) for
		// the `Transparent Data Encryption` (TDE) layer.
		transparent_data_encryption_key_vault_key_id?: string

		// The version of the Microsoft SQL Server.
		version?: string
	})

	#timeouts: close({read?: string})
}
