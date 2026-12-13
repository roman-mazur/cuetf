package res

import "list"

azurerm_container_app_job: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_job")
	close({
		event_trigger_config?:  matchN(1, [#event_trigger_config, list.MaxItems(1) & [...#event_trigger_config]])
		identity?:              matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		manual_trigger_config?: matchN(1, [#manual_trigger_config, list.MaxItems(1) & [...#manual_trigger_config]])
		registry?:              matchN(1, [#registry, [...#registry]])
		schedule_trigger_config?: matchN(1, [#schedule_trigger_config, list.MaxItems(1) & [...#schedule_trigger_config]])
		secret?:   matchN(1, [#secret, [...#secret]])
		template!: matchN(1, [#template, list.MaxItems(1) & list.MinItems(1) & [...#template]])
		timeouts?: #timeouts

		// The ID of the Container App Environment.
		container_app_environment_id!: string

		// The endpoint for the Container App Job event stream.
		event_stream_endpoint?: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Container App Job resource.
		name!: string

		// A list of the Public IP Addresses which the Container App uses for outbound network access.
		outbound_ip_addresses?: [...string]

		// The maximum number of times a replica is allowed to retry.
		replica_retry_limit?: number

		// The maximum number of seconds a replica is allowed to run.
		replica_timeout_in_seconds!: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The name of the workload profile to use for the Container App Job.
		workload_profile_name?: string
	})

	#event_trigger_config: close({
		scale?: matchN(1, [
			_#defs."/$defs/event_trigger_config/$defs/scale",
			[..._#defs."/$defs/event_trigger_config/$defs/scale"],
		])

		// Number of parallel replicas of a job that can run at a given time.
		parallelism?: number

		// Minimum number of successful replica completions before overall job completion.
		replica_completion_count?: number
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

	#manual_trigger_config: close({
		// Number of parallel replicas of a job that can run at a given time.
		parallelism?: number

		// Minimum number of successful replica completions before overall job completion.
		replica_completion_count?: number
	})

	#registry: close({
		// The ID of the Managed Identity to use when pulling from the Container Registry.
		identity?: string

		// The name of the Secret Reference containing the password value for this user
		// on the Container Registry.
		password_secret_name?: string

		// The FQDN for the Container Registry.
		server!: string

		// The username to use for this Container Registry.
		username?: string
	})

	#schedule_trigger_config: close({
		// Cron formatted repeating schedule of a Cron Job.
		cron_expression!: string

		// Number of parallel replicas of a job that can run at a given time.
		parallelism?: number

		// Minimum number of successful replica completions before overall job completion.
		replica_completion_count?: number
	})

	#secret: close({
		// The identity to use for accessing Key Vault reference.
		identity?: string

		// The Key Vault Secret ID. This can be a versioned or version-less ID.
		key_vault_secret_id?: string

		// The Secret name.
		name!: string

		// The value for this secret.
		value?: string
	})

	#template: close({
		container!: matchN(1, [
			_#defs."/$defs/template/$defs/container",
			list.MinItems(1) & [..._#defs."/$defs/template/$defs/container"],
		])
		init_container?: matchN(1, [
			_#defs."/$defs/template/$defs/init_container",
			[..._#defs."/$defs/template/$defs/init_container"],
		])
		volume?: matchN(1, [_#defs."/$defs/template/$defs/volume", [..._#defs."/$defs/template/$defs/volume"]])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/event_trigger_config/$defs/scale": close({
		rules?: matchN(1, [
			_#defs."/$defs/event_trigger_config/$defs/scale/$defs/rules",
			[..._#defs."/$defs/event_trigger_config/$defs/scale/$defs/rules"],
		])

		// Maximum number of job executions that are created for a trigger.
		max_executions?: number

		// Minimum number of job executions that are created for a trigger.
		min_executions?: number

		// Interval to check each event source in seconds.
		polling_interval_in_seconds?: number
	})

	_#defs: "/$defs/event_trigger_config/$defs/scale/$defs/rules": close({
		authentication?: matchN(1, [
			_#defs."/$defs/event_trigger_config/$defs/scale/$defs/rules/$defs/authentication",
			[..._#defs."/$defs/event_trigger_config/$defs/scale/$defs/rules/$defs/authentication"],
		])
		custom_rule_type!: string

		// The ID of the identity used to authenticate with the scale rule backend. This
		// can either be the Resource ID of a User Assigned Identity, or `System` for
		// the System Assigned Identity.
		identity_id?: string
		metadata!: [string]: string
		name!: string
	})

	_#defs: "/$defs/event_trigger_config/$defs/scale/$defs/rules/$defs/authentication": close({
		secret_name!:       string
		trigger_parameter!: string
	})

	_#defs: "/$defs/template/$defs/container": close({
		env?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/env",
			[..._#defs."/$defs/template/$defs/container/$defs/env"],
		])
		liveness_probe?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/liveness_probe",
			[..._#defs."/$defs/template/$defs/container/$defs/liveness_probe"],
		])
		readiness_probe?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/readiness_probe",
			[..._#defs."/$defs/template/$defs/container/$defs/readiness_probe"],
		])
		startup_probe?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/startup_probe",
			[..._#defs."/$defs/template/$defs/container/$defs/startup_probe"],
		])
		volume_mounts?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/volume_mounts",
			[..._#defs."/$defs/template/$defs/container/$defs/volume_mounts"],
		])

		// A list of extra arguments to pass to the container.
		args?: [...string]

		// A command to pass to the container to override the default. This is provided
		// as a list of command line elements without spaces.
		command?: [...string]

		// The amount of vCPU to allocate to the container.
		cpu!: number

		// The amount of ephemeral storage available to the Container App.
		ephemeral_storage?: string

		// The image to use to create the container.
		image!: string

		// The amount of memory to allocate to the container.
		memory!: string

		// The name of the container.
		name!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/env": close({
		// The name of the environment variable.
		name!: string

		// Name of the Container App secret from which to pull the environment variable value.
		secret_name?: string

		// The value for this environment variable. **NOTE:** This value is ignored if
		// `secret_name` is used.
		value?: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/liveness_probe": close({
		header?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/liveness_probe/$defs/header",
			[..._#defs."/$defs/template/$defs/container/$defs/liveness_probe/$defs/header"],
		])

		// The number of consecutive failures required to consider this probe as failed.
		failure_count_threshold?: number

		// The probe hostname. Setting a value for `Host` in `headers` can be used to
		// override this for `HTTP` and `HTTPS` type probes.
		host?: string

		// The time in seconds to wait after the container has started before the probe is started.
		initial_delay?: number

		// How often, in seconds, the probe should run.
		interval_seconds?: number

		// The URI to use with the `host` for HTTP type probes. Not valid for `TCP` type probes.
		path?: string

		// The port number on which to connect.
		port!: number

		// Time in seconds after which the probe times out.
		timeout?: number

		// Type of probe.
		transport!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/liveness_probe/$defs/header": close({
		// The HTTP Header Name.
		name!: string

		// The HTTP Header value.
		value!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/readiness_probe": close({
		header?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/readiness_probe/$defs/header",
			[..._#defs."/$defs/template/$defs/container/$defs/readiness_probe/$defs/header"],
		])

		// The number of consecutive failures required to consider this probe as failed.
		failure_count_threshold?: number

		// The probe hostname. Setting a value for `Host` in `headers` can be used to
		// override this for `HTTP` and `HTTPS` type probes.
		host?: string

		// The number of seconds elapsed after the container has started before the probe is initiated.
		initial_delay?: number

		// How often, in seconds, the probe should run.
		interval_seconds?: number

		// The URI to use for HTTP type probes. Not valid for `TCP` type probes.
		path?: string

		// The port number on which to connect.
		port!: number

		// The number of consecutive successful responses required to consider this probe as successful.
		success_count_threshold?: number

		// Time in seconds after which the probe times out.
		timeout?: number

		// Type of probe.
		transport!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/readiness_probe/$defs/header": close({
		// The HTTP Header Name.
		name!: string

		// The HTTP Header value.
		value!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/startup_probe": close({
		header?: matchN(1, [
			_#defs."/$defs/template/$defs/container/$defs/startup_probe/$defs/header",
			[..._#defs."/$defs/template/$defs/container/$defs/startup_probe/$defs/header"],
		])

		// The number of consecutive failures required to consider this probe as failed.
		failure_count_threshold?: number

		// The value for the host header which should be sent with this probe. If
		// unspecified, the IP Address of the Pod is used as the host header. Setting a
		// value for `Host` in `headers` can be used to override this for `HTTP` and
		// `HTTPS` type probes.
		host?: string

		// The number of seconds elapsed after the container has started before the probe is initiated.
		initial_delay?: number

		// How often, in seconds, the probe should run.
		interval_seconds?: number

		// The URI to use with the `host` for HTTP type probes. Not valid for `TCP` type probes.
		path?: string

		// The port number on which to connect.
		port!: number

		// Time in seconds after which the probe times out.
		timeout?: number

		// Type of probe.
		transport!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/startup_probe/$defs/header": close({
		// The HTTP Header Name.
		name!: string

		// The HTTP Header value.
		value!: string
	})

	_#defs: "/$defs/template/$defs/container/$defs/volume_mounts": close({
		// The name of the volume to mount. This must match the name of a volume defined
		// in the `volume` block.
		name!: string

		// The path within the container at which the volume should be mounted. Must not contain `:`.
		path!: string

		// The sub path of the volume to be mounted in the container.
		sub_path?: string
	})

	_#defs: "/$defs/template/$defs/init_container": close({
		env?: matchN(1, [
			_#defs."/$defs/template/$defs/init_container/$defs/env",
			[..._#defs."/$defs/template/$defs/init_container/$defs/env"],
		])
		volume_mounts?: matchN(1, [
			_#defs."/$defs/template/$defs/init_container/$defs/volume_mounts",
			[..._#defs."/$defs/template/$defs/init_container/$defs/volume_mounts"],
		])

		// A list of extra arguments to pass to the container.
		args?: [...string]

		// A command to pass to the container to override the default. This is provided
		// as a list of command line elements without spaces.
		command?: [...string]

		// The amount of vCPU to allocate to the container.
		cpu?: number

		// The amount of ephemeral storage available to the Container App.
		ephemeral_storage?: string

		// The image to use to create the container.
		image!: string

		// The amount of memory to allocate to the container.
		memory?: string

		// The name of the container.
		name!: string
	})

	_#defs: "/$defs/template/$defs/init_container/$defs/env": close({
		// The name of the environment variable.
		name!: string

		// Name of the Container App secret from which to pull the environment variable value.
		secret_name?: string

		// The value for this environment variable. **NOTE:** This value is ignored if
		// `secret_name` is used.
		value?: string
	})

	_#defs: "/$defs/template/$defs/init_container/$defs/volume_mounts": close({
		// The name of the volume to mount. This must match the name of a volume defined
		// in the `volume` block.
		name!: string

		// The path within the container at which the volume should be mounted. Must not contain `:`.
		path!: string

		// The sub path of the volume to be mounted in the container.
		sub_path?: string
	})

	_#defs: "/$defs/template/$defs/volume": close({
		// Mount options used while mounting the AzureFile.
		mount_options?: string

		// The name of the volume.
		name!: string

		// The name of the `AzureFile` storage. Required when `storage_type` is `AzureFile`.
		storage_name?: string

		// The type of storage to use for the volume.
		storage_type?: string
	})
}
