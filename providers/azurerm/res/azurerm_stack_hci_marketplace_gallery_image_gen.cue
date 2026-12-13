package res

import "list"

azurerm_stack_hci_marketplace_gallery_image: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stack_hci_marketplace_gallery_image")
	close({
		identifier!: matchN(1, [#identifier, list.MaxItems(1) & list.MinItems(1) & [...#identifier]])
		timeouts?:   #timeouts

		// The ID of the Custom Location.
		custom_location_id!: string

		// The hypervisor generation of the Azure Stack HCI Marketplace Gallery Image.
		hyperv_generation!: string
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Stack HCI Marketplace Gallery Image.
		name!: string

		// The Operating System type of the Azure Stack HCI Marketplace Gallery Image.
		os_type!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Azure Stack HCI Storage Path used for this Marketplace Gallery Image.
		storage_path_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The version of the Azure Stack HCI Marketplace Gallery Image.
		version!: string
	})

	#identifier: close({
		// The offer of the Azure Stack HCI Marketplace Gallery Image.
		offer!: string

		// The publisher of the Azure Stack HCI Marketplace Gallery Image.
		publisher!: string

		// The SKU of the Azure Stack HCI Marketplace Gallery Image.
		sku!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
