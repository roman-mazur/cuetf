package data

azurerm_healthcare_dicom_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_healthcare_dicom_service")
	close({
		timeouts?: #timeouts
		authentication?: [...close({
			audience?:  [...string]
			authority?: string
		})]

		// If data partitions are enabled.
		data_partitions_enabled?: bool
		cors?: [...close({
			allow_credentials?:  bool
			allowed_headers?:    [...string]
			allowed_methods?:    [...string]
			allowed_origins?:    [...string]
			max_age_in_seconds?: number
		})]

		// The URL of the key to use for encryption as part of the customer-managed key encryption settings.
		encryption_key_url?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Healthcare DICOM Service.
		name!: string
		id?:   string

		// The URL of the Healthcare DICOM Services.
		service_url?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The ID of the Healthcare Workspace in which the Healthcare DICOM Service exists.
		workspace_id!: string
		private_endpoint?: [...close({
			id?:   string
			name?: string
		})]
		storage?: [...close({
			file_system_name?:   string
			storage_account_id?: string
		})]
	})

	#timeouts: close({read?: string})
}
