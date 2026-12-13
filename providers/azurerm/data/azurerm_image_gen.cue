package data

azurerm_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_image")
	close({
		timeouts?: #timeouts
		data_disk?: [...close({
			blob_uri?:        string
			caching?:         string
			lun?:             number
			managed_disk_id?: string
			size_gb?:         number
		})]

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Image.
		name?: string

		// Regex pattern of the image to match.
		name_regex?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// By default when matching by regex, images are sorted by name in ascending
		// order and the first match is chosen, to sort descending, set this flag.
		sort_descending?: bool
		os_disk?: [...close({
			blob_uri?:        string
			caching?:         string
			managed_disk_id?: string
			os_state?:        string
			os_type?:         string
			size_gb?:         number
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Whether zone resiliency is enabled.
		zone_resilient?: bool
	})

	#timeouts: close({read?: string})
}
