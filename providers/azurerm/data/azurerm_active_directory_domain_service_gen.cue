package data

azurerm_active_directory_domain_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_active_directory_domain_service")
	close({
		timeouts?: #timeouts

		// A unique ID for the managed domain deployment.
		deployment_id?: string

		// The forest type used by the managed domain. One of `ResourceTrusting`, for a
		// _Resource Forest_, or blank, for a _User Forest_.
		domain_configuration_type?: string

		// The Active Directory domain of the Domain Service. See [official
		// documentation](https://learn.microsoft.com/azure/active-directory-domain-services/tutorial-create-instance#create-a-managed-domain)
		// for constraints and recommendations.
		domain_name?: string

		// Whether group-based filtered sync (also called scoped synchronisation) is enabled.
		filtered_sync_enabled?: bool
		id?:                    string

		// The Azure Region in which the resource exists.
		location?: string

		// The display name for your managed Active Directory Domain Service resource.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		notifications?: [...close({
			additional_recipients?: [...string]
			notify_dc_admins?:      bool
			notify_global_admins?:  bool
		})]

		// The SKU of the Domain Service resource.
		sku?: string
		replica_sets?: [...close({
			domain_controller_ip_addresses?: [...string]
			external_access_ip_address?:     string
			id?:                             string
			location?:                       string
			service_status?:                 string
			subnet_id?:                      string
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_id?: string
		secure_ldap?: [...close({
			certificate_expiry?:      string
			certificate_thumbprint?:  string
			enabled?:                 bool
			external_access_enabled?: bool
			public_certificate?:      string
		})]
		security?: [...close({
			kerberos_armoring_enabled?:       bool
			kerberos_rc4_encryption_enabled?: bool
			ntlm_v1_enabled?:                 bool
			sync_kerberos_passwords?:         bool
			sync_ntlm_passwords?:             bool
			sync_on_prem_passwords?:          bool
			tls_v1_enabled?:                  bool
		})]
		sync_owner?: string
		tenant_id?:  string
		version?:    number
	})

	#timeouts: close({read?: string})
}
