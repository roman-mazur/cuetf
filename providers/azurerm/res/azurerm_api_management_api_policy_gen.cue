package res

azurerm_api_management_api_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_policy")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The ID of the API Management API within the API Management Service.
		api_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// The XML Content for this Policy as a string. An XML file can be used here
		// with Terraform's [file
		// function](https://developer.hashicorp.com/terraform/language/functions/file)
		// that is similar to Microsoft's `PolicyFilePath` option. If you need to pass
		// variables into your XML file, use Terraform's [templatefile
		// function](https://developer.hashicorp.com/terraform/language/functions/templatefile).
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
