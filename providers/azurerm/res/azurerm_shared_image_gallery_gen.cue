package res

import "list"

azurerm_shared_image_gallery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_shared_image_gallery")
	close({
		sharing?:  matchN(1, [#sharing, list.MaxItems(1) & [...#sharing]])
		timeouts?: #timeouts

		// A description for this Shared Image Gallery.
		description?: string
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Shared Image Gallery.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Unique Name for this Shared Image Gallery.
		unique_name?: string
	})

	#sharing: close({
		community_gallery?: matchN(1, [
			_#defs."/$defs/sharing/$defs/community_gallery",
			list.MaxItems(1) & [..._#defs."/$defs/sharing/$defs/community_gallery"],
		])

		// The permission of the Shared Image Gallery when sharing.
		permission!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/sharing/$defs/community_gallery": close({
		// The End User Licence Agreement for the Shared Image Gallery.
		eula!: string

		// The community public name of the Shared Image Gallery.
		name?: string

		// Prefix of the community public name for the Shared Image Gallery.
		prefix!: string

		// Email of the publisher for the Shared Image Gallery.
		publisher_email!: string

		// URI of the publisher for the Shared Image Gallery.
		publisher_uri!: string
	})
}
