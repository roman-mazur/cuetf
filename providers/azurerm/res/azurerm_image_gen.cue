package res

import "list"

azurerm_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_image")
	close({
		data_disk?: matchN(1, [#data_disk, [...#data_disk]])
		os_disk?:   matchN(1, [#os_disk, list.MaxItems(1) & [...#os_disk]])
		timeouts?:  #timeouts

		// The Hyper-V Generation Type of the Virtual Machine created from the image as `V1`, `V2`.
		hyper_v_generation?: string
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the image.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Virtual Machine ID from which to create the image.
		source_virtual_machine_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether zone resiliency is enabled.
		zone_resilient?: bool
	})

	#data_disk: close({
		// The URI in Azure storage of the blob that you want to use to create the image.
		blob_uri?: string

		// The caching mode as `ReadWrite`, `ReadOnly`, or `None`.
		caching?: string

		// The ID of the Disk Encryption Set which should be used to encrypt this disk.
		disk_encryption_set_id?: string

		// The logical unit number of the data disk.
		lun?: number

		// The ID of the Managed Disk resource that you want to use to create the image.
		managed_disk_id?: string

		// The size of the image to be created. The target size can't be smaller than the source size.
		size_gb?: number

		// The type of Storage Disk to use.
		storage_type!: string
	})

	#os_disk: close({
		// The URI in Azure storage of the blob that you want to use to create the image.
		blob_uri?: string

		// The caching mode as `ReadWrite`, `ReadOnly`, or `None`.
		caching?: string

		// The ID of the Disk Encryption Set which should be used to encrypt this disk.
		disk_encryption_set_id?: string

		// The ID of the Managed Disk resource that you want to use to create the image.
		managed_disk_id?: string

		// The state of the operating system contained in the blob. Currently, the only
		// value is Generalized.
		os_state?: string

		// The type of operating system contained in the Virtual Machine image.
		os_type?: string

		// The size of the image to be created.
		size_gb?: number

		// The type of Storage Disk to use.
		storage_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
