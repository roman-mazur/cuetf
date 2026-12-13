package res

import "list"

azurerm_spring_cloud_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_service")
	close({
		config_server_git_setting?: matchN(1, [
			#config_server_git_setting,
			list.MaxItems(1) & [...#config_server_git_setting],
		])
		container_registry?:    matchN(1, [#container_registry, [...#container_registry]])
		default_build_service?: matchN(1, [#default_build_service, list.MaxItems(1) & [...#default_build_service]])
		marketplace?:           matchN(1, [#marketplace, list.MaxItems(1) & [...#marketplace]])
		network?:               matchN(1, [#network, list.MaxItems(1) & [...#network]])
		timeouts?:              #timeouts
		trace?:                 matchN(1, [#trace, list.MaxItems(1) & [...#trace]])

		// The size for this Spring Cloud Service's default build agent pool. This field
		// is applicable only for Spring Cloud Service with enterprise tier.
		build_agent_pool_size?: string
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether to allow the log stream in a Virtual Network injected instance to be
		// accessed from the internet.
		log_stream_public_endpoint_enabled?: bool

		// The resource ID of the Managed Environment that the Spring Apps instance
		// builds on. Can only be specified when `sku_tier` is set to `StandardGen2`.
		managed_environment_id?: string

		// The name of the Spring Cloud Service resource.
		name!: string

		// A list of the outbound Public IP Addresses used by this Spring Cloud Service.
		outbound_public_ip_addresses?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		required_network_traffic_rules?: [...close({
			direction?:    string
			fqdns?:        [...string]
			ip_addresses?: [...string]
			port?:         number
			protocol?:     string
		})]

		// Whether to enable the default Service Registry. This field is applicable only
		// for Spring Cloud Service with enterprise tier.
		service_registry_enabled?: bool

		// The ID of the Spring Cloud Service Registry.
		service_registry_id?: string

		// The SKU Name for this Spring Cloud Service.
		sku_name?: string

		// The SKU Tier for this Spring Cloud Service. The attribute is automatically
		// computed from API response except when `managed_environment_id` is defined.
		sku_tier?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether zone redundancy is enabled for this Spring Cloud Service.
		zone_redundant?: bool
	})

	#config_server_git_setting: close({
		http_basic_auth?: matchN(1, [
			_#defs."/$defs/config_server_git_setting/$defs/http_basic_auth",
			list.MaxItems(1) & [..._#defs."/$defs/config_server_git_setting/$defs/http_basic_auth"],
		])
		repository?: matchN(1, [
			_#defs."/$defs/config_server_git_setting/$defs/repository",
			[..._#defs."/$defs/config_server_git_setting/$defs/repository"],
		])
		ssh_auth?: matchN(1, [
			_#defs."/$defs/config_server_git_setting/$defs/ssh_auth",
			list.MaxItems(1) & [..._#defs."/$defs/config_server_git_setting/$defs/ssh_auth"],
		])
		label?: string

		// An array of strings used to search subdirectories of the Git repository.
		search_paths?: [...string]

		// The URI of the default Git repository used as the Config Server back end,
		// should be started with `http://`, `https://`, `git@`, or `ssh://`.
		uri!: string
	})

	#container_registry: close({
		// The name of the container registry.
		name!: string

		// The password of the container registry.
		password!: string

		// The login server of the container registry.
		server!: string

		// The username of the container registry.
		username!: string
	})

	#default_build_service: close({
		// The name of the container registry used in the default build service.
		container_registry_name?: string
	})

	#marketplace: close({
		// The plan ID of the 3rd Party Artifact that is being procured.
		plan!: string

		// The 3rd Party artifact that is being procured.
		product!: string

		// The publisher ID of the 3rd Party Artifact that is being procured.
		publisher!: string
	})

	#network: close({
		// The name of the Resource Group containing network resources of Azure Spring Cloud Apps.
		app_network_resource_group?: string

		// The ID of the Subnet which should host the Spring Boot Applications deployed
		// in this Spring Cloud Service.
		app_subnet_id!: string

		// A list of (at least 3) CIDR ranges (at least /16) which are used to host the
		// Spring Cloud infrastructure, which must not overlap with any existing CIDR
		// ranges in the Subnet.
		cidr_ranges!: [...string]

		// The egress traffic type of the Spring Cloud Service.
		outbound_type?: string

		// Ingress read time out in seconds.
		read_timeout_seconds?: number

		// The name of the Resource Group containing network resources of Azure Spring
		// Cloud Service Runtime.
		service_runtime_network_resource_group?: string

		// The ID of the Subnet where the Service Runtime components of the Spring Cloud Service will exist.
		service_runtime_subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#trace: close({
		// The connection string used for Application Insights.
		connection_string?: string

		// The sampling rate of Application Insights Agent.
		sample_rate?: number
	})

	_#defs: "/$defs/config_server_git_setting/$defs/http_basic_auth": close({
		// The password used to access the Git repository server, required when the Git
		// repository server supports HTTP Basic Authentication.
		password!: string

		// The username that's used to access the Git repository server, required when
		// the Git repository server supports HTTP Basic Authentication.
		username!: string
	})

	_#defs: "/$defs/config_server_git_setting/$defs/repository": close({
		http_basic_auth?: matchN(1, [
			_#defs."/$defs/config_server_git_setting/$defs/repository/$defs/http_basic_auth",
			list.MaxItems(1) & [..._#defs."/$defs/config_server_git_setting/$defs/repository/$defs/http_basic_auth"],
		])
		ssh_auth?: matchN(1, [
			_#defs."/$defs/config_server_git_setting/$defs/repository/$defs/ssh_auth",
			list.MaxItems(1) & [..._#defs."/$defs/config_server_git_setting/$defs/repository/$defs/ssh_auth"],
		])
		label?: string

		// A name to identify on the Git repository, required only if repos exist.
		name!: string

		// An array of strings used to match an application name. For each pattern, use
		// the `{application}/{profile}` format with wildcards.
		pattern?: [...string]

		// An array of strings used to search subdirectories of the Git repository.
		search_paths?: [...string]

		// The URI of the Git repository that's used as the Config Server back end
		// should be started with `http://`, `https://`, `git@`, or `ssh://`.
		uri!: string
	})

	_#defs: "/$defs/config_server_git_setting/$defs/repository/$defs/http_basic_auth": close({
		// The password used to access the Git repository server, required when the Git
		// repository server supports HTTP Basic Authentication.
		password!: string

		// The username that's used to access the Git repository server, required when
		// the Git repository server supports HTTP Basic Authentication.
		username!: string
	})

	_#defs: "/$defs/config_server_git_setting/$defs/repository/$defs/ssh_auth": close({
		// The host key of the Git repository server, should not include the algorithm
		// prefix as covered by `host-key-algorithm`.
		host_key?: string

		// The host key algorithm. Required only if `host-key` exists.
		host_key_algorithm?: string

		// The SSH private key to access the Git repository, required when the URI
		// starts with `git@` or `ssh://`.
		private_key!: string

		// Whether the Config Server instance will fail to start if the host_key does not match.
		strict_host_key_checking_enabled?: bool
	})

	_#defs: "/$defs/config_server_git_setting/$defs/ssh_auth": close({
		// The host key of the Git repository server, should not include the algorithm
		// prefix as covered by `host-key-algorithm`.
		host_key?: string

		// The host key algorithm. Required only if `host-key` exists.
		host_key_algorithm?: string

		// The SSH private key to access the Git repository, required when the URI
		// starts with `git@` or `ssh://`.
		private_key!: string

		// Whether the Config Server instance will fail to start if the host_key does not match.
		strict_host_key_checking_enabled?: bool
	})
}
