package res

import "list"

azurerm_cognitive_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_acls?:         matchN(1, [#network_acls, list.MaxItems(1) & [...#network_acls]])
		network_injection?:    matchN(1, [#network_injection, list.MaxItems(1) & [...#network_injection]])
		storage?:              matchN(1, [#storage, [...#storage]])
		timeouts?:             #timeouts

		// If `kind` is `TextAnalytics` this specifies the ID of the Search Service.
		custom_question_answering_search_service_id?: string

		// If `kind` is `TextAnalytics` this specifies the key of the Search Service.
		custom_question_answering_search_service_key?: string

		// The subdomain name used for Entra ID token-based authentication. This
		// attribute is required when `network_acls` is specified. This attribute is
		// also required when using the OpenAI service with libraries which assume the
		// Azure OpenAI endpoint is a subdomain on `https://openai.azure.com/`, e.g.
		// `https://<custom_subdomain_name>.openai.azure.com/`. This can be specified
		// during creation or added later, but once set changing this forces a new
		// resource to be created.
		custom_subdomain_name?: string

		// Whether to enable the dynamic throttling for this Cognitive Service Account.
		// This attribute cannot be set when the `kind` is `OpenAI` or `AIServices`.
		dynamic_throttling_enabled?: bool

		// The endpoint used to connect to the Cognitive Service Account.
		endpoint?: string

		// List of FQDNs allowed for the Cognitive Account.
		fqdns?: [...string]
		id?:    string

		// The type of Cognitive Service Account that should be created. More
		// information on [upgrade and rollback
		// scenario](https://learn.microsoft.com/azure/ai-foundry/how-to/upgrade-azure-openai?tabs=portal).
		kind!: string

		// Whether local authentication methods is enabled for the Cognitive Account.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The Azure AD Client ID (Application ID). This attribute is only set when kind
		// is `MetricsAdvisor`.
		metrics_advisor_aad_client_id?: string

		// The Azure AD Tenant ID. This attribute is only set when kind is `MetricsAdvisor`.
		metrics_advisor_aad_tenant_id?: string

		// The super user of Metrics Advisor. This attribute is only set when kind is `MetricsAdvisor`.
		metrics_advisor_super_user_name?: string

		// The website name of Metrics Advisor. This attribute is only set when kind is `MetricsAdvisor`.
		metrics_advisor_website_name?: string

		// The name of the Cognitive Service Account.
		name!: string

		// Whether outbound network access is restricted for the Cognitive Account.
		outbound_network_access_restricted?: bool

		// A primary access key which can be used to connect to the Cognitive Service Account.
		primary_access_key?: string

		// Whether project management is enabled. Can only be set to `true` when `kind`
		// is set to `AIServices`. Once enabled, disabling `project_management_enabled`
		// forces a new resource to be created unless `kind` is set to `OpenAI`.
		project_management_enabled?: bool

		// Whether public network access is allowed for the Cognitive Account.
		public_network_access_enabled?: bool

		// A URL to link a QnAMaker Cognitive Account to a QnA runtime.
		qna_runtime_endpoint?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary access key which can be used to connect to the Cognitive Service Account.
		secondary_access_key?: string

		// The SKU Name for this Cognitive Service Account.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#customer_managed_key: close({
		// The Client ID of the User Assigned Identity that has access to the key. This
		// property only needs to be specified when there're multiple identities
		// attached to the Cognitive Account.
		identity_client_id?: string

		// The ID of the Key Vault Key which should be used to Encrypt the data in this Cognitive Account.
		key_vault_key_id!: string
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

	#network_acls: close({
		virtual_network_rules?: matchN(1, [
			_#defs."/$defs/network_acls/$defs/virtual_network_rules",
			[..._#defs."/$defs/network_acls/$defs/virtual_network_rules"],
		])

		// Whether to allow trusted Azure Services to access the service.
		bypass?:         string
		default_action!: string

		// One or more IP Addresses, or CIDR Blocks which should be able to access the Cognitive Account.
		ip_rules?: [...string]
	})

	#network_injection: close({
		// What features network injection applies to.
		scenario!: string

		// The ID of the subnet which the Agent Client is injected into.
		subnet_id!: string
	})

	#storage: close({
		// The client ID of the Managed Identity associated with the storage resource.
		identity_client_id?: string

		// Full resource ID of a Microsoft.Storage resource.
		storage_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/network_acls/$defs/virtual_network_rules": close({
		// Whether ignore missing VNet service endpoint.
		ignore_missing_vnet_service_endpoint?: bool

		// The ID of the subnet which should be able to access this Cognitive Account.
		subnet_id!: string
	})
}
