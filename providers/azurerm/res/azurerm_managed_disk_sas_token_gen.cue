package res

azurerm_managed_disk_sas_token: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_disk_sas_token")
	close({
		timeouts?: #timeouts

		// The level of access required on the disk. Supported are Read, Write.
		access_level!: string

		// The duration for which the export should be allowed.
		duration_in_seconds!: number
		id?:                  string

		// The ID of an existing Managed Disk which should be exported.
		managed_disk_id!: string

		// The computed Shared Access Signature (SAS) of the Managed Disk.
		sas_url?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
