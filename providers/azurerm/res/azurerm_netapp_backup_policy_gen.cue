package res

azurerm_netapp_backup_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_backup_policy")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account in which the NetApp Policy should be created under.
		account_name!: string

		// Provides the number of daily backups to keep.
		daily_backups_to_keep?: number

		// Whether the Backup Policy is enabled.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// Provides the number of monthly backups to keep.
		monthly_backups_to_keep?: number

		// The name of the NetApp Backup Policy.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Provides the number of weekly backups to keep.
		weekly_backups_to_keep?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
