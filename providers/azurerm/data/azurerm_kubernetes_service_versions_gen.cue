package data

azurerm_kubernetes_service_versions: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_kubernetes_service_versions")
	close({
		timeouts?: #timeouts

		// The N-1 minor non-preview version and latest patch.
		default_version?: string
		id?:              string

		// Whether Preview versions of Kubernetes in AKS should be included.
		include_preview?: bool

		// The most recent version available. If `include_preview == false`, this is the
		// most recent non-preview version available.
		latest_version?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// A prefix filter for the versions of Kubernetes which should be returned; for
		// example `1.` will return `1.9` to `1.14`, whereas `1.12` will return
		// `1.12.2`.
		version_prefix?: string

		// The list of all supported versions.
		versions?: [...string]
	})

	#timeouts: close({read?: string})
}
