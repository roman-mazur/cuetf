package res

azurerm_container_registry_webhook: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_webhook")
	close({
		timeouts?: #timeouts

		// A list of actions that trigger the Webhook to post notifications. At least
		// one action needs to be specified.
		actions!: [...string]

		// Custom headers that will be added to the webhook notifications request.
		custom_headers?: [string]: string
		id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Container Registry Webhook. Only Alphanumeric characters allowed.
		name!: string

		// The Name of Container registry this Webhook belongs to.
		registry_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The scope of repositories that can trigger an event. For example, `foo:*`
		// means events for all tags under repository `foo`. `foo:bar` means events for
		// `foo:bar` only. `foo` is equivalent to `foo:latest`. Empty means all events.
		scope?: string

		// The service URI for the Webhook to post notifications.
		service_uri!: string

		// Whether this Webhook triggers notifications.
		status?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
