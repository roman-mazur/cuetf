package data

azurerm_netapp_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_snapshot")
	close({
		timeouts?: #timeouts

		// The name of the NetApp Account where the NetApp Pool exists.
		account_name!: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the NetApp Snapshot.
		name!: string

		// The name of the NetApp Pool where the NetApp Volume exists.
		pool_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The name of the NetApp Volume where the NetApp Snapshot exists.
		volume_name!: string
	})

	#timeouts: close({read?: string})
}
