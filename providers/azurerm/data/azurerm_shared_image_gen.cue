package data

azurerm_shared_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_shared_image")
	close({
		timeouts?: #timeouts

		// Whether the Shared Image supports Accelerated Network.
		accelerated_network_support_enabled?: bool
		architecture?:                        string

		// Whether Confidential Virtual Machines enabled. It will enable all the
		// features of trusted, with higher confidentiality features for isolate
		// machines or encrypted data. Available for Gen2 machines.
		confidential_vm_enabled?: bool

		// Whether supports creation of both Confidential Virtual Machines and Gen2
		// Virtual Machines with standard security from a compatible Gen2 OS disk VHD
		// or Gen2 Managed image.
		confidential_vm_supported?: bool

		// The description of this Shared Image.
		description?: string

		// The End User Licence Agreement for the Shared Image.
		eula?: string

		// The name of the Shared Image Gallery in which the Shared Image exists.
		gallery_name!: string

		// Whether the Shared Image supports hibernation.
		hibernation_enabled?: bool

		// The generation of HyperV that the Virtual Machine used to create the Shared Image is based on.
		hyper_v_generation?: string

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Shared Image.
		name!: string
		identifier?: [...close({
			offer?:     string
			publisher?: string
			sku?:       string
		})]

		// The type of Operating System present in this Shared Image.
		os_type?: string

		// The URI containing the Privacy Statement for this Shared Image.
		privacy_statement_uri?: string

		// The URI containing the Release Notes for this Shared Image.
		release_note_uri?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Whether the Operating System used inside this Image has been specialized (for
		// example, `sysprep` on Windows has been run).
		specialized?: bool
		purchase_plan?: [...close({
			name?:      string
			product?:   string
			publisher?: string
		})]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Whether Trusted Launch has to be enabled for the Virtual Machine created from the Shared Image.
		trusted_launch_enabled?: bool

		// Whether supports creation of both Trusted Launch Virtual Machines and Gen2
		// Virtual Machines with standard security created from the Shared Image.
		trusted_launch_supported?: bool
	})

	#timeouts: close({read?: string})
}
