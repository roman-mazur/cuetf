package res

import "list"

azurerm_kubernetes_fleet_manager: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_fleet_manager")
	close({
		hub_profile?: matchN(1, [#hub_profile, list.MaxItems(1) & [...#hub_profile]])
		timeouts?:    #timeouts
		id?:          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Kubernetes Fleet Manager.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#hub_profile: close({
		dns_prefix!:         string
		fqdn?:               string
		kubernetes_version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
