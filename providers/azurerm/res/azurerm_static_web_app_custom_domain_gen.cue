package res

azurerm_static_web_app_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_static_web_app_custom_domain")
	close({
		timeouts?: #timeouts

		// The Domain Name which should be associated with this Static Site.
		domain_name!: string
		id?:          string

		// The ID of the Static Site.
		static_web_app_id!: string

		// Token to be used with `dns-txt-token` validation.
		validation_token?: string
		validation_type!:  string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
