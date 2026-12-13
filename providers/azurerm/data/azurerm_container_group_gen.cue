package data

azurerm_container_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_group")
	close({
		timeouts?: #timeouts

		// The FQDN of the Container Group instance derived from `dns_name_label`.
		fqdn?: string
		id?:   string

		// The IP address allocated to the Container Group instance.
		ip_address?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Container Group instance.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The subnet resource IDs for a Container Group.
		subnet_ids?: [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
