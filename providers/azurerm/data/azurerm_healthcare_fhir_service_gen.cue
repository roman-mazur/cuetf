package data

azurerm_healthcare_fhir_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_healthcare_fhir_service")
	close({
		timeouts?: #timeouts

		// The list of the access policies of the service instance.
		access_policy_object_ids?: [...string]
		authentication?: [...close({
			audience?:            string
			authority?:           string
			smart_proxy_enabled?: bool
		})]

		// The name of the Storage Account which the operation configuration information is exported to.
		configuration_export_storage_account_name?: string

		// The list of azure container registry settings used for convert data operation
		// of the service instance.
		container_registry_login_server_url?: [...string]

		// The kind of the Healthcare FHIR Service.
		kind?: string
		cors?: [...close({
			allowed_headers?:     [...string]
			allowed_methods?:     [...string]
			allowed_origins?:     [...string]
			credentials_allowed?: bool
			max_age_in_seconds?:  number
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Healthcare FHIR Service.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Healthcare Workspace in which the Healthcare FHIR Service exists.
		workspace_id!: string
	})

	#timeouts: close({read?: string})
}
