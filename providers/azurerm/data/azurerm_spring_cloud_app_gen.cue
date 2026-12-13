package data

azurerm_spring_cloud_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_spring_cloud_app")
	close({
		timeouts?: #timeouts

		// The Fully Qualified DNS Name.
		fqdn?: string

		// Whether only HTTPS is allowed.
		https_only?: bool
		id?:         string

		// Whether the Spring Cloud Application has a public endpoint.
		is_public?: bool
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of the Spring Cloud Application.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The name of the Spring Cloud Service.
		service_name!: string
		persistent_disk?: [...close({
			mount_path?: string
			size_in_gb?: number
		})]

		// Whether End to End TLS is Enabled.
		tls_enabled?: bool

		// The public endpoint of the Spring Cloud Application.
		url?: string
	})

	#timeouts: close({read?: string})
}
