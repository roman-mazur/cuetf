package res

import "list"

azurerm_shared_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_shared_image")
	close({
		identifier!:    matchN(1, [#identifier, list.MaxItems(1) & list.MinItems(1) & [...#identifier]])
		purchase_plan?: matchN(1, [#purchase_plan, list.MaxItems(1) & [...#purchase_plan]])
		timeouts?:      #timeouts

		// Whether the Shared Image supports Accelerated Network.
		accelerated_network_support_enabled?: bool

		// CPU architecture supported by an OS.
		architecture?: string

		// Whether Confidential Virtual Machines enabled. It will enable all the
		// features of trusted, with higher confidentiality features for isolate
		// machines or encrypted data. Available for Gen2 machines.
		confidential_vm_enabled?: bool

		// Whether supports creation of both Confidential Virtual Machines and Gen2
		// Virtual Machines with standard security from a compatible Gen2 OS disk VHD
		// or Gen2 Managed image.
		confidential_vm_supported?: bool

		// A description of this Shared Image.
		description?: string

		// Whether the Shared Image supports NVMe disks.
		disk_controller_type_nvme_enabled?: bool

		// One or more Disk Types not allowed for the Image.
		disk_types_not_allowed?: [...string]

		// The end of life date in RFC3339 format of the Image.
		end_of_life_date?: string

		// The End User Licence Agreement for the Shared Image.
		eula?: string

		// The name of the Shared Image Gallery in which this Shared Image should exist.
		gallery_name!: string

		// Whether the Shared Image supports hibernation.
		hibernation_enabled?: bool

		// The generation of HyperV that the Virtual Machine used to create the Shared Image is based on.
		hyper_v_generation?: string
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// Maximum memory in GB recommended for the Image.
		max_recommended_memory_in_gb?: number

		// Maximum count of vCPUs recommended for the Image.
		max_recommended_vcpu_count?: number

		// Minimum memory in GB recommended for the Image.
		min_recommended_memory_in_gb?: number

		// Minimum count of vCPUs recommended for the Image.
		min_recommended_vcpu_count?: number

		// The name of the Shared Image.
		name!: string

		// The type of Operating System present in this Shared Image.
		os_type!: string

		// The URI containing the Privacy Statement associated with this Shared Image.
		privacy_statement_uri?: string

		// The URI containing the Release Notes associated with this Shared Image.
		release_note_uri?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the Operating System used inside this Image has been specialized (for
		// example, `sysprep` on Windows has been run).
		specialized?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether Trusted Launch has to be enabled for the Virtual Machine created from the Shared Image.
		trusted_launch_enabled?: bool

		// Whether supports creation of both Trusted Launch Virtual Machines and Gen2
		// Virtual Machines with standard security created from the Shared Image.
		trusted_launch_supported?: bool
	})

	#identifier: close({
		// The Offer Name for this Shared Image.
		offer!: string

		// The Publisher Name for this Gallery Image.
		publisher!: string

		// The Name of the SKU for this Gallery Image.
		sku!: string
	})

	#purchase_plan: close({
		// The Purchase Plan Name for this Shared Image.
		name!: string

		// The Purchase Plan Product for this Gallery Image.
		product?: string

		// The Purchase Plan Publisher for this Gallery Image.
		publisher?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
