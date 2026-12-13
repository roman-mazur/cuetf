package res

import "list"

azurerm_container_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app")
	close({
		dapr?:     matchN(1, [#dapr, list.MaxItems(1) & [...#dapr]])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		ingress?:  matchN(1, [#ingress, list.MaxItems(1) & [...#ingress]])
		registry?: matchN(1, [#registry, [...#registry]])
		secret?:   matchN(1, [#secret, [...#secret]])
		template!: matchN(1, [#template, list.MaxItems(1) & list.MinItems(1) & [...#template]])
		timeouts?: #timeouts

		// The ID of the Container App Environment within which this Container App should exist.
		container_app_environment_id!: string

		// The ID of the Custom Domain Verification for this Container App.
		custom_domain_verification_id?: string
		id?:                            string

		// The FQDN of the Latest Revision of the Container App.
		latest_revision_fqdn?: string

		// The name of the latest Container Revision.
		latest_revision_name?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The maximum of inactive revisions allowed for this Container App.
		max_inactive_revisions?: number

		// The name for this Container App.
		name!: string

		// A list of the Public IP Addresses which the Container App uses for outbound network access.
		outbound_ip_addresses?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The revisions operational mode for the Container App. In `Single` mode, a
		// single revision is in operation at any given time. In `Multiple` mode, more
		// than one revision can be active at a time and can be configured with load
		// distribution via the `traffic_weight` block in the `ingress` configuration.
		revision_mode!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The name of the Workload Profile in the Container App Environment to place this Container App.
		workload_profile_name?: string
	})

	#dapr: close({
		// The Dapr Application Identifier.
		app_id!: string

		// The port which the application is listening on. This is the same as the `ingress` port.
		app_port?: number

		// The protocol for the app.
		app_protocol?: string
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

	#ingress: close({
		cors?: matchN(1, [
			_#defs."/$defs/ingress/$defs/cors",
			list.MaxItems(1) & [..._#defs."/$defs/ingress/$defs/cors"],
		])
		ip_security_restriction?: matchN(1, [
			_#defs."/$defs/ingress/$defs/ip_security_restriction",
			[..._#defs."/$defs/ingress/$defs/ip_security_restriction"],
		])
		traffic_weight!: matchN(1, [
			_#defs."/$defs/ingress/$defs/traffic_weight",
			list.MinItems(1) & [..._#defs."/$defs/ingress/$defs/traffic_weight"],
		])

		// Whether this ingress should allow insecure connections.
		allow_insecure_connections?: bool

		// The client certificate mode for the Ingress.
		client_certificate_mode?: string
		custom_domain?: [...close({
			certificate_binding_type?: string
			certificate_id?:           string
			name?:                     string
		})]

		// The exposed port on the container for the Ingress traffic.
		exposed_port?: number

		// Whether connections to this Ingress from outside the Container App Environment are enabled.
		external_enabled?: bool

		// The FQDN of the ingress.
		fqdn?: string

		// Whether session affinity is enabled.
		session_affinity_enabled?: bool

		// The target port on the container for the Ingress traffic.
		target_port!: number

		// The transport method for the Ingress.
		transport?: string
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
		azure_queue_scale_rule?: matchN(1, [
			_#defs."/$defs/template/$defs/azure_queue_scale_rule",
			[..._#defs."/$defs/template/$defs/azure_queue_scale_rule"],
		])
		container!: matchN(1, [
			_#defs."/$defs/template/$defs/container",
			list.MinItems(1) & [..._#defs."/$defs/template/$defs/container"],
		])
		custom_scale_rule?: matchN(1, [
			_#defs."/$defs/template/$defs/custom_scale_rule",
			[..._#defs."/$defs/template/$defs/custom_scale_rule"],
		])
		http_scale_rule?: matchN(1, [
			_#defs."/$defs/template/$defs/http_scale_rule",
			[..._#defs."/$defs/template/$defs/http_scale_rule"],
		])
		init_container?: matchN(1, [
			_#defs."/$defs/template/$defs/init_container",
			[..._#defs."/$defs/template/$defs/init_container"],
		])
		tcp_scale_rule?: matchN(1, [
			_#defs."/$defs/template/$defs/tcp_scale_rule",
			[..._#defs."/$defs/template/$defs/tcp_scale_rule"],
		])
		volume?: matchN(1, [_#defs."/$defs/template/$defs/volume", [..._#defs."/$defs/template/$defs/volume"]])

		// The number of seconds to wait before scaling down the number of instances again.
		cooldown_period_in_seconds?: number

		// The maximum number of replicas for this container.
		max_replicas?: number

		// The minimum number of replicas for this container.
		min_replicas?: number

		// The interval in seconds used for polling KEDA.
		polling_interval_in_seconds?: number

		// The suffix for the revision. This value must be unique for the lifetime of
		// the Resource. If omitted the service will use a hash function to create one.
		revision_suffix?: string

		// The time in seconds after the container is sent the termination signal before
		// the process is forcibly killed.
		termination_grace_period_seconds?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/ingress/$defs/cors": close({
		// Whether user credentials are allowed in the cross-origin request.
		allow_credentials_enabled?: bool

		// The list of request headers that are permitted in the actual request.
		allowed_headers?: [...string]

		// The list of HTTP methods that are allowed when accessing the resource in a cross-origin request.
		allowed_methods?: [...string]

		// The list of origins that are allowed to make cross-origin calls.
		allowed_origins!: [...string]

		// The list of headers exposed to the browser in the response to a cross-origin request.
		exposed_headers?: [...string]

		// The number of seconds that the browser can cache the results of a preflight request.
		max_age_in_seconds?: number
	})

	_#defs: "/$defs/ingress/$defs/ip_security_restriction": close({
		// The IP-filter action. `Allow` or `Deny`.
		action!: string

		// Describe the IP restriction rule that is being sent to the container-app.
		description?: string

		// The incoming IP address or range of IP addresses (in CIDR notation).
		ip_address_range!: string

		// Name for the IP restriction rule.
		name!: string
	})

	_#defs: "/$defs/ingress/$defs/traffic_weight": close({
		// The label to apply to the revision as a name prefix for routing traffic.
		label?: string

		// This traffic Weight applies to the latest stable Container Revision. At most
		// only one `traffic_weight` block can have the `latest_revision` set to
		// `true`.
		latest_revision?: bool

		// The percentage of traffic which should be sent this revision.
		percentage!: number

		// The suffix string to which this `traffic_weight` applies.
		revision_suffix?: string
	})

	_#defs: "/$defs/template/$defs/azure_queue_scale_rule": close({
		authentication!: matchN(1, [
			_#defs."/$defs/template/$defs/azure_queue_scale_rule/$defs/authentication",
			list.MinItems(1) & [..._#defs."/$defs/template/$defs/azure_queue_scale_rule/$defs/authentication"],
		])

		// The name of the Scaling Rule.
		name!: string

		// The value of the length of the queue to trigger scaling actions.
		queue_length!: number

		// The name of the Azure Queue.
		queue_name!: string
	})

	_#defs: "/$defs/template/$defs/azure_queue_scale_rule/$defs/authentication": close({
		// The name of the Container App Secret to use for this Scale Rule Authentication.
		secret_name!: string

		// The Trigger Parameter name to use to supply the value retrieved from the `secret_name`.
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

	_#defs: "/$defs/template/$defs/custom_scale_rule": close({
		authentication?: matchN(1, [
			_#defs."/$defs/template/$defs/custom_scale_rule/$defs/authentication",
			[..._#defs."/$defs/template/$defs/custom_scale_rule/$defs/authentication"],
		])
		custom_rule_type!: string

		// The ID of the identity used to authenticate with the scale rule backend. This
		// can either be the Resource ID of a User Assigned Identity, or `System` for
		// the System Assigned Identity.
		identity_id?: string
		metadata!: [string]: string
		name!: string
	})

	_#defs: "/$defs/template/$defs/custom_scale_rule/$defs/authentication": close({
		secret_name!:       string
		trigger_parameter!: string
	})

	_#defs: "/$defs/template/$defs/http_scale_rule": close({
		authentication?: matchN(1, [
			_#defs."/$defs/template/$defs/http_scale_rule/$defs/authentication",
			[..._#defs."/$defs/template/$defs/http_scale_rule/$defs/authentication"],
		])

		// The number of concurrent requests to trigger scaling.
		concurrent_requests!: string

		// The name of the Scaling Rule.
		name!: string
	})

	_#defs: "/$defs/template/$defs/http_scale_rule/$defs/authentication": close({
		// The name of the Container App Secret to use for this Scale Rule Authentication.
		secret_name!: string

		// The Trigger Parameter name to supply the value retrieved from the `secret_name`.
		trigger_parameter?: string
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

	_#defs: "/$defs/template/$defs/tcp_scale_rule": close({
		authentication?: matchN(1, [
			_#defs."/$defs/template/$defs/tcp_scale_rule/$defs/authentication",
			[..._#defs."/$defs/template/$defs/tcp_scale_rule/$defs/authentication"],
		])

		// The number of concurrent requests to trigger scaling.
		concurrent_requests!: string

		// The name of the Scaling Rule.
		name!: string
	})

	_#defs: "/$defs/template/$defs/tcp_scale_rule/$defs/authentication": close({
		// The name of the Container App Secret to use for this Scale Rule Authentication.
		secret_name!: string

		// The Trigger Parameter name to supply the value retrieved from the `secret_name`.
		trigger_parameter?: string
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
