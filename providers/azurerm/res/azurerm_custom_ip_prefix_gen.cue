package res

azurerm_custom_ip_prefix: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_custom_ip_prefix")
	close({
		timeouts?: #timeouts

		// The `cidr` of the Custom IP Prefix, either IPv4 or IPv6.
		cidr!: string

		// The custom IP prefix should be commissioned after provisioning in Azure.
		commissioning_enabled?: bool
		id?:                    string

		// The custom IP prefix should not be publicly advertised on the Internet when
		// commissioned (regional commissioning feature).
		internet_advertising_disabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Custom IP Prefix.
		name!: string

		// The ID of the parent prefix. Only needed when creating a regional/child IPv6 prefix.
		parent_custom_ip_prefix_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The expiration date of the Route Origin Authorization (ROA) document which
		// has been filed with the Routing Internet Registry (RIR) for this prefix. The
		// expected format is `YYYY-MM-DD`.
		roa_validity_end_date?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The signed base64-encoded authorization message, which will be sent to
		// Microsoft for WAN verification. Refer to [Azure
		// documentation](https://learn.microsoft.com/azure/virtual-network/ip-services/create-custom-ip-address-prefix-cli#certificate-readiness)
		// for more details about the process for your RIR.
		wan_validation_signed_message?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
