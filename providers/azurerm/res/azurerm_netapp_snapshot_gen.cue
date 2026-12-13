package res

azurerm_netapp_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_snapshot")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account in which the NetApp Pool should be created.
		account_name!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NetApp Snapshot.
		name!: string

		// The name of the NetApp pool in which the NetApp Volume should be created.
		pool_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the NetApp volume in which the NetApp Snapshot should be created.
		volume_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
