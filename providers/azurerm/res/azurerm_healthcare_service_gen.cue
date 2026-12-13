package res

import "list"

azurerm_healthcare_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_healthcare_service")
	close({
		authentication_configuration?: matchN(1, [
			#authentication_configuration,
			list.MaxItems(1) & [...#authentication_configuration],
		])
		cors_configuration?: matchN(1, [#cors_configuration, list.MaxItems(1) & [...#cors_configuration]])
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:           #timeouts

		// A set of Azure object IDs that are allowed to access the Service.
		access_policy_object_ids?: [...string]

		// The name of the Storage Account which the operation configuration information is exported to.
		configuration_export_storage_account_name?: string

		// A versionless Key Vault Key ID for CMK encryption of the backing database.
		cosmosdb_key_vault_key_versionless_id?: string

		// The provisioned throughput for the backing database. Range of `400`-`100000`.
		cosmosdb_throughput?: number
		id?:                  string

		// The type of the service. Values at time of publication are: `fhir`, `fhir-Stu3` and `fhir-R4`.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the service instance. Used for service endpoint, must be unique within the audience.
		name!: string

		// Whether public network access is enabled or disabled for this service instance.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#authentication_configuration: close({
		// The intended audience to receive authentication tokens for the service.
		audience?: string

		// The Azure Active Directory (tenant) that serves as the authentication
		// authority to access the service. Authority must be registered to Azure AD
		// and in the following format: <https://{Azure-AD-endpoint}/{tenant-id}.
		authority?: string

		// Enables the 'SMART on FHIR' option for mobile and web implementations.
		smart_proxy_enabled?: bool
	})

	#cors_configuration: close({
		// If credentials are allowed via CORS.
		allow_credentials?: bool

		// A set of headers to be allowed via CORS.
		allowed_headers?: [...string]

		// The methods to be allowed via CORS.
		allowed_methods?: [...string]

		// A set of origins to be allowed via CORS.
		allowed_origins?: [...string]

		// The max age to be allowed via CORS.
		max_age_in_seconds?: number
	})

	#identity: close({
		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
