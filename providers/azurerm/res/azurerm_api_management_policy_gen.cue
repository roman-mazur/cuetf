package res

azurerm_api_management_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_policy")
	close({
		timeouts?: #timeouts

		// The ID of the API Management service.
		api_management_id!: string
		id?:                string

		// The XML Content for this Policy as a string. An XML file can be used here
		// with Terraform's [file
		// function](https://developer.hashicorp.com/terraform/language/functions/file)
		// that is similar to Microsoft's `PolicyFilePath` option. To integrate
		// frontend and backend services in Azure API Management, utilize the
		// [`set-backend-service`](https://learn.microsoft.com/azure/api-management/set-backend-service-policy)
		// policy, specifying the `base-url` value. Typically, this value corresponds
		// to the `url` property defined in the
		// [`azurerm_api_management_backend`](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management_backend)
		// configuration.
		xml_content?: string

		// A link to a Policy XML Document, which must be publicly available.
		xml_link?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
