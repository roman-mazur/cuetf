package data

azurerm_container_registry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_registry")
	close({
		timeouts?: #timeouts

		// Whether the Administrator account is enabled for this Container Registry.
		admin_enabled?: bool

		// The Password associated with the Container Registry Admin account - if the
		// admin account is enabled.
		admin_password?: string

		// The Username associated with the Container Registry Admin account - if the
		// admin account is enabled.
		admin_username?: string

		// Whether dedicated data endpoints for this Container Registry are enabled.
		data_endpoint_enabled?: bool

		// A set of data endpoint hostnames associated with the container registry if
		// data endpoints are enabled.
		data_endpoint_host_names?: [...string]
		id?:                       string

		// The Azure Region in which the resource exists.
		location?: string

		// The URL that can be used to log into the container registry.
		login_server?: string

		// The name of the Container Registry.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SKU of this Container Registry, such as `Basic`.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
