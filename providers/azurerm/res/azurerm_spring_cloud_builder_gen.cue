package res

import "list"

azurerm_spring_cloud_builder: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_builder")
	close({
		build_pack_group!: matchN(1, [#build_pack_group, list.MinItems(1) & [...#build_pack_group]])
		stack!:            matchN(1, [#stack, list.MaxItems(1) & list.MinItems(1) & [...#stack]])
		timeouts?:         #timeouts
		id?:               string

		// The name which should be used for this Spring Cloud Builder.
		name!: string

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string
	})

	#build_pack_group: close({
		// A list of the build pack's IDs.
		build_pack_ids?: [...string]

		// The name which should be used for this build pack group.
		name!: string
	})

	#stack: close({
		// The ID of the ClusterStack.
		id!: string

		// The version of the ClusterStack.
		version!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
