package res

azurerm_data_protection_backup_instance_postgresql_flexible_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_instance_postgresql_flexible_server")
	close({
		timeouts?: #timeouts

		// The ID of the Backup Policy.
		backup_policy_id!: string
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Backup Instance for the PostgreSQL Flexible Server.
		name!: string

		// The protection state of the Backup Instance PostgreSQL Flexible Server.
		protection_state?: string

		// The ID of the MySQL Flexible Server.
		server_id!: string

		// The ID of the Backup Vault.
		vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
