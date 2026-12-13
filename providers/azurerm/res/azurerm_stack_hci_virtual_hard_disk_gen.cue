package res

azurerm_stack_hci_virtual_hard_disk: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_virtual_hard_disk")
	close({
		timeouts?: #timeouts

		// The block size of the disk in bytes.
		block_size_in_bytes?: number

		// The ID of the Custom Location.
		custom_location_id!: string

		// The format of the disk file.
		disk_file_format?: string

		// The size of the disk in GB.
		disk_size_in_gb!: number

		// Whether to enable dynamic sizing for the Azure Stack HCI Virtual Hard Disk.
		dynamic_enabled?: bool

		// The hypervisor generation of the Azure Stack HCI Virtual Hard Disk.
		hyperv_generation?: string
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The logical sector size of the disk in bytes.
		logical_sector_in_bytes?: number

		// The name which should be used for this Azure Stack HCI Virtual Hard Disk.
		name!: string

		// The physical sector size of the disk in bytes.
		physical_sector_in_bytes?: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Azure Stack HCI Storage Path used for this Virtual Hard Disk.
		storage_path_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
