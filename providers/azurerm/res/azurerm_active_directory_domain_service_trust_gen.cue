package res

azurerm_active_directory_domain_service_trust: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_active_directory_domain_service_trust")
	close({
		timeouts?: #timeouts

		// The ID of the Active Directory Domain Service.
		domain_service_id!: string
		id?:                string

		// The name which should be used for this Active Directory Domain Service Trust.
		name!: string

		// The password of the inbound trust set in the on-premise Active Directory Domain Service.
		password!: string

		// A list of DNS IPs that are used to resolve the on-premise Active Directory Domain Service.
		trusted_domain_dns_ips!: [...string]

		// The FQDN of the on-premise Active Directory Domain Service.
		trusted_domain_fqdn!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
