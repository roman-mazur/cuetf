package data

azurerm_notification_hub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_notification_hub")
	close({
		timeouts?: #timeouts
		apns_credential?: [...close({
			application_mode?: string
			bundle_id?:        string
			key_id?:           string
			team_id?:          string
			token?:            string
		})]

		// The Azure Region in which the resource exists.
		location?:       string
		gcm_credential?: [...close({api_key?: string})]

		// The Name of the Notification Hub.
		name!: string
		id?:   string

		// The Name of the Notification Hub Namespace which contains the Notification Hub.
		namespace_name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
