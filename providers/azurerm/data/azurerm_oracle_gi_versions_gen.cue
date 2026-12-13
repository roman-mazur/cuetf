package data

azurerm_oracle_gi_versions: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_gi_versions")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The model name of the Cloud Exadata Infrastructure resource. This is used to
		// filter out the available GI versions compatible with the given model.
		shape?: string

		// A list of valid GI software versions.
		versions?: [...string]

		// The Azure zone for the Cloud Exadata Infrastructure, used to filter the
		// available GI versions within a given zone.
		zone?: string
	})

	#timeouts: close({read?: string})
}
