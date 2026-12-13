package res

import "list"

azurerm_iothub_device_update_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_device_update_instance")
	close({
		diagnostic_storage_account?: matchN(1, [
			#diagnostic_storage_account,
			list.MaxItems(1) & [...#diagnostic_storage_account],
		])
		timeouts?: #timeouts

		// The ID of the IoT Hub Device Update Account where the IoT Hub Device Update Instance exists.
		device_update_account_id!: string

		// Whether the diagnostic log collection is enabled.
		diagnostic_enabled?: bool
		id?:                 string

		// The ID of the IoT Hub associated with the IoT Hub Device Update Instance.
		iothub_id!: string

		// The name which should be used for this IoT Hub Device Update Instance.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#diagnostic_storage_account: close({
		// Connection String of the Diagnostic Storage Account.
		connection_string?: string

		// Connection String of the Diagnostic Storage Account.
		connection_string_wo?: string

		// An integer value used to trigger an update for `connection_string_wo`.
		connection_string_wo_version?: number

		// Resource ID of the Diagnostic Storage Account.
		id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
