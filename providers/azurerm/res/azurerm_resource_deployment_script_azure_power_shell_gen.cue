package res

import "list"

azurerm_resource_deployment_script_azure_power_shell: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_deployment_script_azure_power_shell")
	close({
		container?:            matchN(1, [#container, list.MaxItems(1) & [...#container]])
		environment_variable?: matchN(1, [#environment_variable, [...#environment_variable]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		storage_account?:      matchN(1, [#storage_account, list.MaxItems(1) & [...#storage_account]])
		timeouts?:             #timeouts

		// The cleanup preference when the script execution gets in a terminal state.
		cleanup_preference?: string

		// Command line arguments to pass to the script.
		command_line?: string

		// Gets or sets how the deployment script should be forced to execute even if
		// the script resource has not changed. Can be current time stamp or a GUID.
		force_update_tag?: string
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Resource Deployment Script. The name
		// length must be from 1 to 260 characters. The name can only contain
		// alphanumeric, underscore, parentheses, hyphen and period, and it cannot end
		// with a period.
		name!: string

		// List of script outputs.
		outputs?: string

		// URI for the script. This is the entry point for the external script.
		primary_script_uri?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Interval for which the service retains the script resource after it reaches a
		// terminal state. Resource will be deleted when this duration expires. The
		// time duration should be between `1` hour and `26` hours (inclusive) and
		// should be specified in ISO 8601 format.
		retention_interval!: string

		// Script body.
		script_content?: string

		// Supporting files for the external script.
		supporting_script_uris?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Maximum allowed script execution time specified in ISO 8601 format. Needs to
		// be greater than 0 and smaller than 1 day.
		timeout?: string
		version!: string
	})

	#container: close({
		// Container Group name, if not specified then the name will get auto-generated.
		// For more information, refer to the [Container
		// Configuration](https://learn.microsoft.com/rest/api/resources/deployment-scripts/create?tabs=HTTP#containerconfiguration)
		// documentation.
		container_group_name?: string
	})

	#environment_variable: close({
		// The name of the environment variable.
		name!: string

		// The value of the secure environment variable.
		secure_value?: string

		// The value of the environment variable.
		value?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#storage_account: close({
		// The Storage Account access key.
		key!: string

		// The Storage Account name.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
