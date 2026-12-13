package res

import "list"

azurerm_container_registry_task: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_task")
	close({
		agent_setting?:       matchN(1, [#agent_setting, list.MaxItems(1) & [...#agent_setting]])
		base_image_trigger?:  matchN(1, [#base_image_trigger, list.MaxItems(1) & [...#base_image_trigger]])
		docker_step?:         matchN(1, [#docker_step, list.MaxItems(1) & [...#docker_step]])
		encoded_step?:        matchN(1, [#encoded_step, list.MaxItems(1) & [...#encoded_step]])
		file_step?:           matchN(1, [#file_step, list.MaxItems(1) & [...#file_step]])
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		platform?:            matchN(1, [#platform, list.MaxItems(1) & [...#platform]])
		registry_credential?: matchN(1, [#registry_credential, list.MaxItems(1) & [...#registry_credential]])
		source_trigger?:      matchN(1, [#source_trigger, [...#source_trigger]])
		timeouts?:            #timeouts
		timer_trigger?:       matchN(1, [#timer_trigger, [...#timer_trigger]])

		// The name of the dedicated Container Registry Agent Pool for this Container Registry Task.
		agent_pool_name?: string

		// The ID of the Container Registry that this Container Registry Task resides in.
		container_registry_id!: string

		// Whether this Container Registry Task should be enabled.
		enabled?: bool
		id?:      string

		// Whether this Container Registry Task is a system task.
		is_system_task?: bool

		// The template that describes the run log artifact.
		log_template?: string

		// The name which should be used for this Container Registry Task.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The timeout of this Container Registry Task in seconds. The valid range lies from 300 to 28800.
		timeout_in_seconds?: number
	})

	#agent_setting: close({
		// The number of cores required for the Container Registry Task.
		cpu!: number
	})

	#base_image_trigger: close({
		// Whether the trigger should be enabled.
		enabled?: bool

		// The name which should be used for this trigger.
		name!: string

		// The type of the trigger.
		type!: string

		// The endpoint URL for receiving the trigger.
		update_trigger_endpoint?: string

		// Type of payload body for the trigger.
		update_trigger_payload_type?: string
	})

	#docker_step: close({
		// A map of arguments to be used when executing this step.
		arguments?: [string]: string

		// Whether the image cache should be enabled.
		cache_enabled?: bool

		// The token (Git PAT or SAS token of Storage Account blob) associated with the
		// context for this step.
		context_access_token!: string

		// The URL (absolute or relative) of the source context for this step. If the
		// context is a URL you can reference a specific branch or folder via
		// `#branch:folder`.
		context_path!: string

		// The Dockerfile path relative to the source context.
		dockerfile_path!: string

		// A list of fully qualified image names including the repository and tag.
		image_names?: [...string]

		// Whether the image built should be pushed to the registry.
		push_enabled?: bool

		// A map of *secret* arguments to be used when executing this step.
		secret_arguments?: [string]: string

		// The name of the target build stage for the docker build.
		target?: string
	})

	#encoded_step: close({
		// The token (Git PAT or SAS token of Storage Account blob) associated with the
		// context for this step.
		context_access_token?: string

		// The URL (absolute or relative) of the source context for this step.
		context_path?: string

		// A map of secret values that can be passed when running a task.
		secret_values?: [string]: string

		// The (optionally base64 encoded) content of the build template.
		task_content!: string

		// The (optionally base64 encoded) content of the build parameters.
		value_content?: string

		// A map of values that can be passed when running a task.
		values?: [string]: string
	})

	#file_step: close({
		// The token (Git PAT or SAS token of Storage Account blob) associated with the
		// context for this step.
		context_access_token?: string

		// The URL (absolute or relative) of the source context for this step.
		context_path?: string

		// A map of secret values that can be passed when running a task.
		secret_values?: [string]: string

		// The task template file path relative to the source context.
		task_file_path!: string

		// The parameters file path relative to the source context.
		value_file_path?: string

		// A map of values that can be passed when running a task.
		values?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#platform: close({
		// The OS architecture.
		architecture?: string

		// The operating system type required for the task.
		os!: string

		// The variant of the CPU.
		variant?: string
	})

	#registry_credential: close({
		custom?: matchN(1, [
			_#defs."/$defs/registry_credential/$defs/custom",
			[..._#defs."/$defs/registry_credential/$defs/custom"],
		])
		source?: matchN(1, [
			_#defs."/$defs/registry_credential/$defs/source",
			list.MaxItems(1) & [..._#defs."/$defs/registry_credential/$defs/source"],
		])
	})

	#source_trigger: close({
		authentication?: matchN(1, [
			_#defs."/$defs/source_trigger/$defs/authentication",
			list.MaxItems(1) & [..._#defs."/$defs/source_trigger/$defs/authentication"],
		])

		// The branch name of the source code.
		branch?: string

		// Whether the trigger should be enabled.
		enabled?: bool

		// A list of source events corresponding to the trigger.
		events!: [...string]

		// The name which should be used for this trigger.
		name!: string

		// The full URL to the source code repository.
		repository_url!: string

		// The type of the source control service.
		source_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#timer_trigger: close({
		// Whether the trigger should be enabled.
		enabled?: bool

		// The name which should be used for this trigger.
		name!: string

		// The CRON expression for the task schedule.
		schedule!: string
	})

	_#defs: "/$defs/registry_credential/$defs/custom": close({
		// The Managed Identity assigned to this custom credential. For User Assigned
		// Identity, the value is the client ID of the identity. For System Assigned
		// Identity, the value is `[system]`.
		identity?: string

		// The login server of the custom Container Registry.
		login_server!: string

		// The password for logging into the custom Container Registry.
		password?: string

		// The username for logging into the custom Container Registry.
		username?: string
	})

	_#defs: "/$defs/registry_credential/$defs/source": close({
		// The login mode for the source registry.
		login_mode!: string
	})

	_#defs: "/$defs/source_trigger/$defs/authentication": close({
		// Time in seconds that the token remains valid.
		expire_in_seconds?: number

		// The refresh token used to refresh the access token.
		refresh_token?: string

		// The scope of the access token.
		scope?: string

		// The access token used to access the source control provider.
		token!: string

		// The type of the token.
		token_type!: string
	})
}
