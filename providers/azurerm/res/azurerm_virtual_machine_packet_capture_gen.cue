package res

import "list"

azurerm_virtual_machine_packet_capture: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_packet_capture")
	close({
		filter?:           matchN(1, [#filter, [...#filter]])
		storage_location!: matchN(1, [#storage_location, list.MaxItems(1) & list.MinItems(1) & [...#storage_location]])
		timeouts?:         #timeouts
		id?:               string

		// The number of bytes captured per packet. The remaining bytes are truncated.
		maximum_bytes_per_packet?: number

		// Maximum size of the capture in Bytes.
		maximum_bytes_per_session?: number

		// The maximum duration of the capture session in seconds.
		maximum_capture_duration_in_seconds?: number

		// The name to use for this Network Packet Capture.
		name!: string

		// The resource ID of the Network Watcher.
		network_watcher_id!: string

		// The resource ID of the target Virtual Machine to capture packets from.
		virtual_machine_id!: string
	})

	#filter: close({
		local_ip_address?:  string
		local_port?:        string
		protocol!:          string
		remote_ip_address?: string
		remote_port?:       string
	})

	#storage_location: close({
		file_path?:          string
		storage_account_id?: string
		storage_path?:       string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
