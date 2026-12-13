package data

azurerm_cognitive_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_cognitive_account")
	close({
		timeouts?: #timeouts

		// The ID of the Search Service.
		custom_question_answering_search_service_id?: string

		// The subdomain name used for Entra ID token-based authentication.
		custom_subdomain_name?: string
		customer_managed_key?: [...close({
			identity_client_id?: string
			key_vault_key_id?:   string
		})]

		// Whether dynamic throttling is enabled for this Cognitive Services Account.
		dynamic_throttling_enabled?: bool

		// The endpoint of the Cognitive Services Account.
		endpoint?: string

		// List of FQDNs allowed for the Cognitive Services Account.
		fqdns?: [...string]

		// The type of the Cognitive Services Account.
		kind?: string
		id?:   string

		// Whether local authentication methods are enabled for the Cognitive Services Account.
		local_auth_enabled?: bool
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The Microsoft Entra Application (client) ID.
		metrics_advisor_aad_client_id?: string

		// The Microsoft Entra Tenant ID.
		metrics_advisor_aad_tenant_id?: string

		// The super user of Metrics Advisor.
		metrics_advisor_super_user_name?: string

		// The website name of Metrics Advisor.
		metrics_advisor_website_name?: string

		// The name of the Cognitive Services Account.
		name!: string

		// Whether outbound network access is restricted for the Cognitive Services Account.
		outbound_network_access_restricted?: bool

		// The primary access key of the Cognitive Services Account.
		primary_access_key?: string

		// Whether project management is enabled.
		project_management_enabled?: bool
		network_acls?: [...close({
			bypass?:         string
			default_action?: string
			ip_rules?:       [...string]
			virtual_network_rules?: [...close({
				ignore_missing_vnet_service_endpoint?: bool
				subnet_id?:                            string
			})]
		})]

		// Whether public network access is allowed for the Cognitive Services Account.
		public_network_access_enabled?: bool
		network_injection?: [...close({
			scenario?:  string
			subnet_id?: string
		})]

		// The link to the QNA runtime.
		qna_runtime_endpoint?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary access key of the Cognitive Services Account.
		secondary_access_key?: string

		// The SKU name of the Cognitive Services Account.
		sku_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		storage?: [...close({
			identity_client_id?: string
			storage_account_id?: string
		})]
	})

	#timeouts: close({read?: string})
}
