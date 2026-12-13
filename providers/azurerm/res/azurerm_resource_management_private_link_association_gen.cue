package res

azurerm_resource_management_private_link_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_management_private_link_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Management Group ID within which this Private Link Association should exist.
		management_group_id!: string

		// The name of this Private Link Association, which should be a UUID. If `name`
		// is not provided, a UUID will be generated, you should use [the
		// `ignore_changes` attribute to ignore changes to this
		// field](https://developer.hashicorp.com/terraform/language/block/resource#ignore_changes).
		name?: string

		// Whether public network access is allowed.
		public_network_access_enabled!: bool

		// The Resource ID of Resource Management Private Link.
		resource_management_private_link_id!: string

		// The Tenant ID.
		tenant_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
