package res

import "list"

azurerm_spring_cloud_build_pack_binding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_build_pack_binding")
	close({
		launch?:   matchN(1, [#launch, list.MaxItems(1) & [...#launch]])
		timeouts?: #timeouts

		// The Build Pack Binding Type.
		binding_type?: string
		id?:           string

		// The name which should be used for this Spring Cloud Build Pack Binding.
		name!: string

		// The ID of the Spring Cloud Builder.
		spring_cloud_builder_id!: string
	})

	#launch: close({
		// A map of non-sensitive properties for launchProperties.
		properties?: [string]: string

		// A map of sensitive properties for launchProperties.
		secrets?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
