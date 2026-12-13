package res

azurerm_virtual_machine_data_disk_attachment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_data_disk_attachment")
	close({
		timeouts?: #timeouts

		// The caching requirements for this Data Disk.
		caching!: string

		// The Create Option of the Data Disk, such as `Empty` or `Attach`.
		create_option?: string
		id?:            string

		// The Logical Unit Number of the Data Disk, which needs to be unique within the Virtual Machine.
		lun!: number

		// The ID of an existing Managed Disk which should be attached.
		managed_disk_id!: string

		// The ID of the Virtual Machine to which the Data Disk should be attached.
		virtual_machine_id!: string

		// Whether Write Accelerator is enabled on the disk. This can only be enabled on
		// `Premium_LRS` Managed Disks with no caching and [M-Series
		// VMs](https://learn.microsoft.com/azure/virtual-machines/workloads/sap/how-to-enable-write-accelerator).
		write_accelerator_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
