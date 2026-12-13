package res

import "list"

azurerm_container_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_group")
	close({
		container!:                 matchN(1, [#container, list.MinItems(1) & [...#container]])
		diagnostics?:               matchN(1, [#diagnostics, list.MaxItems(1) & [...#diagnostics]])
		dns_config?:                matchN(1, [#dns_config, list.MaxItems(1) & [...#dns_config]])
		identity?:                  matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		image_registry_credential?: matchN(1, [#image_registry_credential, [...#image_registry_credential]])
		init_container?:            matchN(1, [#init_container, [...#init_container]])
		timeouts?:                  #timeouts

		// The DNS label/name for the Container Group's IP.
		dns_name_label?: string

		// The value representing the security enum. `Noreuse`, `ResourceGroupReuse`,
		// `SubscriptionReuse`, `TenantReuse` or `Unsecure`.
		dns_name_label_reuse_policy?: string
		exposed_port?: [...close({
			port?:     number
			protocol?: string
		})]

		// The FQDN of the Container Group derived from `dns_name_label`.
		fqdn?: string

		// The IP address allocated to the Container Group.
		ip_address?: string
		id?:         string

		// The IP address type of the container. `Public`, `Private` or `None`. If set
		// to `Private`, `subnet_ids` also needs to be set.
		ip_address_type?: string

		// The Key Vault Key URI for CMK encryption.
		key_vault_key_id?: string

		// The User Assigned Identity that has access to the Key Vault Key. If not
		// specified, the RP principal named "Azure Container Instance Service" will be
		// used instead. Make sure the identity has the proper `key_permissions` set,
		// at least with `Get`, `UnwrapKey`, `WrapKey` and `GetRotationPolicy`.
		key_vault_user_assigned_identity_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Container Group.
		name!: string

		// The OS for the Container Group.
		os_type!: string

		// The priority of the Container Group.
		priority?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Restart policy for the Container Group.
		restart_policy?: string

		// The SKU of the Container Group.
		sku?: string

		// The subnet resource IDs for a Container Group.
		subnet_ids?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#container: close({
		liveness_probe?: matchN(1, [
			_#defs."/$defs/container/$defs/liveness_probe",
			list.MaxItems(1) & [..._#defs."/$defs/container/$defs/liveness_probe"],
		])
		ports?: matchN(1, [_#defs."/$defs/container/$defs/ports", [..._#defs."/$defs/container/$defs/ports"]])
		readiness_probe?: matchN(1, [
			_#defs."/$defs/container/$defs/readiness_probe",
			list.MaxItems(1) & [..._#defs."/$defs/container/$defs/readiness_probe"],
		])
		security?: matchN(1, [_#defs."/$defs/container/$defs/security", [..._#defs."/$defs/container/$defs/security"]])
		volume?:   matchN(1, [_#defs."/$defs/container/$defs/volume", [..._#defs."/$defs/container/$defs/volume"]])

		// A list of commands which should be run on the container.
		commands?: [...string]

		// The required number of CPU cores of the containers.
		cpu!: number

		// The upper limit of the number of CPU cores of the containers.
		cpu_limit?: number

		// A list of environment variables to be set on the container. Specified as a
		// map of name/value pairs.
		environment_variables?: [string]: string

		// The container image name.
		image!: string

		// The required memory of the containers in GB.
		memory!: number

		// The upper limit of the memory of the containers in GB.
		memory_limit?: number

		// The name of the Container.
		name!: string

		// A list of sensitive environment variables to be set on the container.
		// Specified as a map of name/value pairs.
		secure_environment_variables?: [string]: string
	})

	#diagnostics: close({
		log_analytics!: matchN(1, [
			_#defs."/$defs/diagnostics/$defs/log_analytics",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/diagnostics/$defs/log_analytics"],
		])
	})

	#dns_config: close({
		// A list of nameservers the containers will search out to resolve requests.
		nameservers!: [...string]

		// A list of [resolver configuration
		// options](https://man7.org/linux/man-pages/man5/resolv.conf.5.html).
		options?: [...string]

		// A list of search domains that DNS requests will search along.
		search_domains?: [...string]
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

	#image_registry_credential: close({
		// The password with which to connect to the registry.
		password?: string

		// The address to use to connect to the registry without protocol
		// (`https`/`http`). For example: `myacr.acr.io`.
		server!: string

		// The identity ID for the private registry.
		user_assigned_identity_id?: string

		// The username with which to connect to the registry.
		username?: string
	})

	#init_container: close({
		security?: matchN(1, [
			_#defs."/$defs/init_container/$defs/security",
			[..._#defs."/$defs/init_container/$defs/security"],
		])
		volume?: matchN(1, [
			_#defs."/$defs/init_container/$defs/volume",
			[..._#defs."/$defs/init_container/$defs/volume"],
		])

		// A list of commands which should be run on the container.
		commands?: [...string]

		// A list of environment variables to be set on the container. Specified as a
		// map of name/value pairs.
		environment_variables?: [string]: string

		// The container image name.
		image!: string

		// The name of the Container.
		name!: string

		// A list of sensitive environment variables to be set on the container.
		// Specified as a map of name/value pairs.
		secure_environment_variables?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/container/$defs/liveness_probe": close({
		http_get?: matchN(1, [
			_#defs."/$defs/container/$defs/liveness_probe/$defs/http_get",
			[..._#defs."/$defs/container/$defs/liveness_probe/$defs/http_get"],
		])

		// Commands to be run to validate container readiness.
		exec?: [...string]

		// How many times to try the probe before restarting the container (liveness
		// probe) or marking the container as unhealthy (readiness probe).
		failure_threshold?: number

		// Number of seconds after the container has started before liveness or
		// readiness probes are initiated.
		initial_delay_seconds?: number

		// How often (in seconds) to perform the probe.
		period_seconds?: number

		// Minimum consecutive successes for the probe to be considered successful after having failed.
		success_threshold?: number

		// Number of seconds after which the probe times out.
		timeout_seconds?: number
	})

	_#defs: "/$defs/container/$defs/liveness_probe/$defs/http_get": close({
		// A map of HTTP headers used to access on the container.
		http_headers?: [string]: string

		// Path to access on the HTTP server.
		path?: string

		// Number of the port to access on the container.
		port?: number

		// Scheme to use for connecting to the host.
		scheme?: string
	})

	_#defs: "/$defs/container/$defs/ports": close({
		// The port number the container will expose.
		port?: number

		// The network protocol associated with port.
		protocol?: string
	})

	_#defs: "/$defs/container/$defs/readiness_probe": close({
		http_get?: matchN(1, [
			_#defs."/$defs/container/$defs/readiness_probe/$defs/http_get",
			[..._#defs."/$defs/container/$defs/readiness_probe/$defs/http_get"],
		])

		// Commands to be run to validate container readiness.
		exec?: [...string]

		// How many times to try the probe before restarting the container (liveness
		// probe) or marking the container as unhealthy (readiness probe).
		failure_threshold?: number

		// Number of seconds after the container has started before liveness or
		// readiness probes are initiated.
		initial_delay_seconds?: number

		// How often (in seconds) to perform the probe.
		period_seconds?: number

		// Minimum consecutive successes for the probe to be considered successful after having failed.
		success_threshold?: number

		// Number of seconds after which the probe times out.
		timeout_seconds?: number
	})

	_#defs: "/$defs/container/$defs/readiness_probe/$defs/http_get": close({
		// A map of HTTP headers used to access on the container.
		http_headers?: [string]: string

		// Path to access on the HTTP server.
		path?: string

		// Number of the port to access on the container.
		port?: number

		// Scheme to use for connecting to the host.
		scheme?: string
	})

	_#defs: "/$defs/container/$defs/security": close({
		// Whether the container's permission is elevated to privileged.
		privilege_enabled!: bool
	})

	_#defs: "/$defs/container/$defs/volume": close({
		git_repo?: matchN(1, [
			_#defs."/$defs/container/$defs/volume/$defs/git_repo",
			list.MaxItems(1) & [..._#defs."/$defs/container/$defs/volume/$defs/git_repo"],
		])

		// Boolean as to whether the mounted volume should be an empty directory.
		empty_dir?: bool

		// The path on which this volume is to be mounted.
		mount_path!: string

		// The name of the volume mount.
		name!: string

		// Whether the volume is to be mounted as read only.
		read_only?: bool

		// A map of secrets that will be mounted as files in the volume.
		secret?: [string]: string

		// The Azure Storage Share that is to be mounted as a volume.
		share_name?:          string
		storage_account_key?: string

		// The Azure Storage Account from which the volume is to be mounted.
		storage_account_name?: string
	})

	_#defs: "/$defs/container/$defs/volume/$defs/git_repo": close({
		// The directory into which the repository should be cloned.
		directory?: string

		// The commit hash of the revision to be cloned. If unspecified, the HEAD revision is cloned.
		revision?: string

		// The Git repository to be cloned.
		url!: string
	})

	_#defs: "/$defs/diagnostics/$defs/log_analytics": close({
		// The log type which should be used.
		log_type?: string

		// Any metadata required for Log Analytics.
		metadata?: [string]: string

		// The Workspace ID of the Log Analytics Workspace.
		workspace_id!: string

		// The Workspace Key of the Log Analytics Workspace.
		workspace_key!: string
	})

	_#defs: "/$defs/init_container/$defs/security": close({
		// Whether the container's permission is elevated to privileged.
		privilege_enabled!: bool
	})

	_#defs: "/$defs/init_container/$defs/volume": close({
		git_repo?: matchN(1, [
			_#defs."/$defs/init_container/$defs/volume/$defs/git_repo",
			list.MaxItems(1) & [..._#defs."/$defs/init_container/$defs/volume/$defs/git_repo"],
		])

		// Boolean as to whether the mounted volume should be an empty directory.
		empty_dir?: bool

		// The path on which this volume is to be mounted.
		mount_path!: string

		// The name of the volume mount.
		name!: string

		// Whether the volume is to be mounted as read only.
		read_only?: bool

		// A map of secrets that will be mounted as files in the volume.
		secret?: [string]: string

		// The Azure Storage Share that is to be mounted as a volume.
		share_name?:          string
		storage_account_key?: string

		// The Azure Storage Account from which the volume is to be mounted.
		storage_account_name?: string
	})

	_#defs: "/$defs/init_container/$defs/volume/$defs/git_repo": close({
		// The directory into which the repository should be cloned.
		directory?: string

		// The commit hash of the revision to be cloned. If unspecified, the HEAD revision is cloned.
		revision?: string

		// The Git repository to be cloned.
		url!: string
	})
}
