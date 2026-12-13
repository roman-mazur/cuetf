package res

azurerm_storage_account_network_rules: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account_network_rules")
	close({
		private_link_access?: matchN(1, [#private_link_access, [...#private_link_access]])
		timeouts?:            #timeouts

		// Whether traffic is bypassed for Logging/Metrics/AzureServices.
		bypass?: [...string]

		// The default action of allow or deny when no other rules match.
		default_action!: string
		id?:             string

		// List of public IP or IP ranges in CIDR Format. Only IPv4 addresses are
		// allowed. Private IP address ranges (as defined in [RFC
		// 1918](https://tools.ietf.org/html/rfc1918#section-3)) are not allowed.
		ip_rules?: [...string]

		// The ID of the Storage Account.
		storage_account_id!: string

		// A list of Virtual Network subnet IDs to secure the Storage Account.
		virtual_network_subnet_ids?: [...string]
	})

	#private_link_access: close({
		// The resource ID of the resource access rule to be granted access.
		endpoint_resource_id!: string

		// The tenant ID of the resource of the resource access rule to be granted access.
		endpoint_tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
