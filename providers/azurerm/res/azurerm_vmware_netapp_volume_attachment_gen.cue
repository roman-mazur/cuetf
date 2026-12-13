package res

azurerm_vmware_netapp_volume_attachment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vmware_netapp_volume_attachment")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Azure VMware Solution Private Cloud
		// Netapp File Volume Attachment.
		name!: string

		// The netapp file volume for this Azure VMware Solution Private Cloud Netapp
		// File Volume Attachment to connect to.
		netapp_volume_id!: string

		// The vmware cluster for this Azure VMware Solution Private Cloud Netapp File
		// Volume Attachment to be associated with.
		vmware_cluster_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
