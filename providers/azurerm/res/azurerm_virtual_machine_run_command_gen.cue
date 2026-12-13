package res

import "list"

azurerm_virtual_machine_run_command: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_run_command")
	close({
		error_blob_managed_identity?: matchN(1, [
			#error_blob_managed_identity,
			list.MaxItems(1) & [...#error_blob_managed_identity],
		])
		output_blob_managed_identity?: matchN(1, [
			#output_blob_managed_identity,
			list.MaxItems(1) & [...#output_blob_managed_identity],
		])
		parameter?:           matchN(1, [#parameter, [...#parameter]])
		protected_parameter?: matchN(1, [#protected_parameter, [...#protected_parameter]])
		source!:              matchN(1, [#source, list.MaxItems(1) & list.MinItems(1) & [...#source]])
		timeouts?:            #timeouts

		// The Azure storage blob where script error stream will be uploaded.
		error_blob_uri?: string
		id?:             string

		// The Azure Region in which to provision the resource.
		location!: string
		instance_view?: [...close({
			end_time?:          string
			error_message?:     string
			execution_message?: string
			execution_state?:   string
			exit_code?:         number
			output?:            string
			start_time?:        string
		})]

		// The name of this Virtual Machine Run Command.
		name!: string

		// The Azure storage blob where script output stream will be uploaded.
		output_blob_uri?: string

		// The user account password on the VM when executing the Virtual Machine Run Command.
		run_as_password?: string

		// The user account on the VM when executing the Virtual Machine Run Command.
		run_as_user?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Virtual Machine ID within which this Virtual Machine Run Command should exist.
		virtual_machine_id!: string
	})

	#error_blob_managed_identity: close({
		// The client ID of the Managed Identity.
		client_id?: string

		// The object ID of the Managed Identity.
		object_id?: string
	})

	#output_blob_managed_identity: close({
		// The client ID of the Managed Identity.
		client_id?: string

		// The object ID of the Managed Identity.
		object_id?: string
	})

	#parameter: close({
		// The run parameter name.
		name!: string

		// The run parameter value.
		value!: string
	})

	#protected_parameter: close({
		// The run parameter name.
		name!: string

		// The run parameter value.
		value!: string
	})

	#source: close({
		script_uri_managed_identity?: matchN(1, [
			_#defs."/$defs/source/$defs/script_uri_managed_identity",
			list.MaxItems(1) & [..._#defs."/$defs/source/$defs/script_uri_managed_identity"],
		])
		command_id?: string
		script?:     string
		script_uri?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/source/$defs/script_uri_managed_identity": close({
		// The client ID of the Managed Identity.
		client_id?: string

		// The object ID of the Managed Identity.
		object_id?: string
	})
}
