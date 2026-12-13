package data

azurerm_api_management: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management")
	close({
		timeouts?: #timeouts
		additional_location?: [...close({
			capacity?:             number
			gateway_regional_url?: string
			location?:             string
			private_ip_addresses?: [...string]
			public_ip_address_id?: string
			public_ip_addresses?:  [...string]
			zones?:                [...string]
		})]

		// The URL for the Developer Portal associated with this API Management service.
		developer_portal_url?: string

		// The URL for the Gateway in the Default Region.
		gateway_regional_url?: string

		// The URL for the API Management Service's Gateway.
		gateway_url?: string

		// The Azure Region in which the resource exists.
		location?: string
		hostname_configuration?: [...close({
			developer_portal?: [...close({
				host_name?:                    string
				key_vault_certificate_id?:     string
				negotiate_client_certificate?: bool
			})]
			management?: [...close({
				host_name?:                    string
				key_vault_certificate_id?:     string
				negotiate_client_certificate?: bool
			})]
			portal?: [...close({
				host_name?:                    string
				key_vault_certificate_id?:     string
				negotiate_client_certificate?: bool
			})]
			proxy?: [...close({
				default_ssl_binding?:          bool
				host_name?:                    string
				key_vault_certificate_id?:     string
				negotiate_client_certificate?: bool
			})]
			scm?: [...close({
				host_name?:                    string
				key_vault_certificate_id?:     string
				negotiate_client_certificate?: bool
			})]
		})]

		// The URL for the Management API.
		management_api_url?: string
		id?:                 string

		// The email address from which the notification will be sent.
		notification_sender_email?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The URL of the Publisher Portal.
		portal_url?: string

		// The Private IP addresses of the API Management Service.
		private_ip_addresses?: [...string]

		// ID of the standard SKU IPv4 Public IP. Available only for Premium and
		// Developer SKU deployed in a Virtual Network.
		public_ip_address_id?: string
		name!:                 string

		// The Public IP addresses of the API Management Service.
		public_ip_addresses?: [...string]

		// The email of Publisher/Company of the API Management Service.
		publisher_email?: string

		// The name of the Publisher/Company of the API Management Service.
		publisher_name?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SCM (Source Code Management) endpoint.
		scm_url?: string

		// The SKU of the API Management Service consisting of the name and capacity,
		// separated by an underscore.
		sku_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		tenant_access?: [...close({
			enabled?:       bool
			primary_key?:   string
			secondary_key?: string
			tenant_id?:     string
		})]
	})

	#timeouts: close({read?: string})
}
