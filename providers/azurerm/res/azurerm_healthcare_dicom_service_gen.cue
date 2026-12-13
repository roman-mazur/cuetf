package res

import "list"

azurerm_healthcare_dicom_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_dicom_service")
	close({
		cors?:     matchN(1, [#cors, list.MaxItems(1) & [...#cors]])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		storage?:  matchN(1, [#storage, list.MaxItems(1) & [...#storage]])
		timeouts?: #timeouts
		authentication?: [...close({
			audience?:  [...string]
			authority?: string
		})]

		// If data partitions are enabled.
		data_partitions_enabled?: bool

		// The URL of the key to use for encryption as part of the customer-managed key
		// encryption settings. For more details, refer to the [Azure Customer-Managed
		// Keys
		// Overview](https://learn.microsoft.com/azure/storage/common/customer-managed-keys-overview).
		encryption_key_url?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name of the Healthcare DICOM Service.
		name!: string

		// Whether to enable public networks when data plane traffic coming from public
		// networks while Private Endpoint is enabled.
		public_network_access_enabled?: bool

		// The URL of the Healthcare DICOM Services.
		service_url?: string
		private_endpoint?: [...close({
			id?:   string
			name?: string
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Healthcare Workspace where the Healthcare DICOM Service should exist.
		workspace_id!: string
	})

	#cors: close({
		// Whether to allow credentials in CORS.
		allow_credentials?: bool

		// A list of allowed headers for CORS.
		allowed_headers?: [...string]

		// A list of allowed methods for CORS.
		allowed_methods?: [...string]

		// A list of allowed origins for CORS.
		allowed_origins?: [...string]

		// The maximum age in seconds for the CORS configuration (must be between 0 and 99998 inclusive).
		max_age_in_seconds?: number
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#storage: close({
		// The filesystem name of connected Storage Account.
		file_system_name!: string

		// The resource ID of connected Storage Account.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
