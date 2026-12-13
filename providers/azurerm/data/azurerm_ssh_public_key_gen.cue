package data

azurerm_ssh_public_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_ssh_public_key")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this SSH Public Key.
		name!: string

		// The SSH public key used to authenticate to a Virtual Machine through SSH.
		public_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
