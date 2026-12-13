package res

import "list"

azurerm_healthcare_fhir_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_fhir_service")
	close({
		authentication!: matchN(1, [#authentication, list.MaxItems(1) & list.MinItems(1) & [...#authentication]])
		cors?:           matchN(1, [#cors, list.MaxItems(1) & [...#cors]])
		identity?:       matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		oci_artifact?:   matchN(1, [#oci_artifact, [...#oci_artifact]])
		timeouts?:       #timeouts

		// A list of the access policies of the service instance.
		access_policy_object_ids?: [...string]

		// The name of the Storage Account which the operation configuration information is exported to.
		configuration_export_storage_account_name?: string

		// A list of azure container registry settings used for convert data operation
		// of the service instance.
		container_registry_login_server_url?: [...string]
		id?:                                  string

		// The kind of the Healthcare FHIR Service.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthcare FHIR Service.
		name!: string

		// Whether public networks access is enabled.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Healthcare Workspace where the Healthcare FHIR Service should exist.
		workspace_id!: string
	})

	#authentication: close({
		// The intended audience to receive authentication tokens for the service.
		audience!: string

		// The Azure Active Directory (tenant) that serves as the authentication
		// authority to access the service. Authority must be registered to Azure AD
		// and in the following format: <https://{Azure-AD-endpoint}/{tenant-id}.
		authority!: string

		// Whether smart proxy is enabled.
		smart_proxy_enabled?: bool
	})

	#cors: close({
		// A set of headers to be allowed via CORS.
		allowed_headers!: [...string]

		// The methods to be allowed via CORS.
		allowed_methods!: [...string]

		// A set of origins to be allowed via CORS.
		allowed_origins!: [...string]

		// If credentials are allowed via CORS.
		credentials_allowed?: bool

		// The max age to be allowed via CORS.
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

	#oci_artifact: close({
		// A digest of an image within Azure container registry used for export
		// operations of the service instance to narrow the artifacts down.
		digest?: string

		// An image within Azure container registry used for export operations of the service instance.
		image_name?: string

		// An Azure container registry used for export operations of the service instance.
		login_server!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
