package res

aws_bedrockagentcore_agent_runtime: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_bedrockagentcore_agent_runtime")
	close({
		agent_runtime_artifact?:       matchN(1, [#agent_runtime_artifact, [...#agent_runtime_artifact]])
		authorizer_configuration?:     matchN(1, [#authorizer_configuration, [...#authorizer_configuration]])
		filesystem_configuration?:     matchN(1, [#filesystem_configuration, [...#filesystem_configuration]])
		network_configuration?:        matchN(1, [#network_configuration, [...#network_configuration]])
		protocol_configuration?:       matchN(1, [#protocol_configuration, [...#protocol_configuration]])
		request_header_configuration?: matchN(1, [#request_header_configuration, [...#request_header_configuration]])
		timeouts?:                     #timeouts
		agent_runtime_arn?:            string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                string
		agent_runtime_id?:      string
		agent_runtime_name!:    string
		agent_runtime_version?: string
		description?:           string
		environment_variables?: [string]: string
		lifecycle_configuration?: [...close({
			idle_runtime_session_timeout?: number
			max_lifetime?:                 number
		})]
		platform_version?: string
		role_arn!:         string
		tags?: [string]:     string
		tags_all?: [string]: string
		workload_identity_details?: [...close({workload_identity_arn?: string})]
	})

	#agent_runtime_artifact: close({
		code_configuration?: matchN(1, [
			_#defs."/$defs/agent_runtime_artifact/$defs/code_configuration",
			[..._#defs."/$defs/agent_runtime_artifact/$defs/code_configuration"],
		])
		container_configuration?: matchN(1, [
			_#defs."/$defs/agent_runtime_artifact/$defs/container_configuration",
			[..._#defs."/$defs/agent_runtime_artifact/$defs/container_configuration"],
		])
	})

	#authorizer_configuration: close({
		custom_jwt_authorizer?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer",
			[..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer"],
		])
	})

	#filesystem_configuration: close({
		efs_access_point?: matchN(1, [
			_#defs."/$defs/filesystem_configuration/$defs/efs_access_point",
			[..._#defs."/$defs/filesystem_configuration/$defs/efs_access_point"],
		])
		s3_files_access_point?: matchN(1, [
			_#defs."/$defs/filesystem_configuration/$defs/s3_files_access_point",
			[..._#defs."/$defs/filesystem_configuration/$defs/s3_files_access_point"],
		])
		session_storage?: matchN(1, [
			_#defs."/$defs/filesystem_configuration/$defs/session_storage",
			[..._#defs."/$defs/filesystem_configuration/$defs/session_storage"],
		])
	})

	#network_configuration: close({
		network_mode_config?: matchN(1, [
			_#defs."/$defs/network_configuration/$defs/network_mode_config",
			[..._#defs."/$defs/network_configuration/$defs/network_mode_config"],
		])
		network_mode!: string
	})

	#protocol_configuration: close({server_protocol?: string})

	#request_header_configuration: close({request_header_allowlist?: [...string]})

	#timeouts: close({
		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		create?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
		// applicable if changes are saved into state before the destroy operation
		// occurs.
		delete?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		update?: string
	})

	_#defs: "/$defs/agent_runtime_artifact/$defs/code_configuration": close({
		code?: matchN(1, [
			_#defs."/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code",
			[..._#defs."/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code"],
		])
		entry_point!: [...string]
		runtime!:     string
	})

	_#defs: "/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code": close({
		s3?: matchN(1, [
			_#defs."/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code/$defs/s3",
			[..._#defs."/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code/$defs/s3"],
		])
	})

	_#defs: "/$defs/agent_runtime_artifact/$defs/code_configuration/$defs/code/$defs/s3": close({
		bucket!:     string
		prefix!:     string
		version_id?: string
	})

	_#defs: "/$defs/agent_runtime_artifact/$defs/container_configuration": close({container_uri!: string})

	_#defs: "/$defs/authorizer_configuration/$defs/custom_jwt_authorizer": close({
		allowed_workload_configuration?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration"
			],
		])
		custom_claim?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim",
			[..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim"],
		])
		private_endpoint?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint",
			[..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint"],
		])
		private_endpoint_overrides?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides",
			[..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides"],
		])
		allowed_audience?: [...string]
		allowed_clients?:  [...string]
		allowed_scopes?:   [...string]
		discovery_url!:    string
	})

	_#defs: "/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration": close({
		hosting_environment?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration/$defs/hosting_environment",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration/$defs/hosting_environment"
			],
		])
		workload_identities?: [...string]
	})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/allowed_workload_configuration/$defs/hosting_environment": close(
			{arn!: string},
		)

	_#defs: "/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim": close({
		authorizing_claim_match_value?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value"
			],
		])
		inbound_token_claim_name!:       string
		inbound_token_claim_value_type!: string
	})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value": close({
			claim_match_value?: matchN(1, [
				_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value/$defs/claim_match_value",
				[
					..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value/$defs/claim_match_value"
				],
			])
			claim_match_operator!: string
		})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/custom_claim/$defs/authorizing_claim_match_value/$defs/claim_match_value": close({
			match_value_string?:      string
			match_value_string_list?: [...string]
		})

	_#defs: "/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint": close({
		managed_vpc_resource?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/managed_vpc_resource",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/managed_vpc_resource"
			],
		])
		self_managed_lattice_resource?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/self_managed_lattice_resource",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/self_managed_lattice_resource"
			],
		])
	})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/managed_vpc_resource": close({
			endpoint_ip_address_type!: string
			routing_domain?:           string
			security_group_ids?:       [...string]
			subnet_ids!:               [...string]
			tags?: [string]: string
			vpc_identifier!: string
		})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint/$defs/self_managed_lattice_resource": close(
			{resource_configuration_identifier?: string},
		)

	_#defs: "/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides": close({
		private_endpoint?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint",
			[
				..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint"
			],
		])
		domain!: string
	})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint": close({
			managed_vpc_resource?: matchN(1, [
				_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/managed_vpc_resource",
				[
					..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/managed_vpc_resource"
				],
			])
			self_managed_lattice_resource?: matchN(1, [
				_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/self_managed_lattice_resource",
				[
					..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/self_managed_lattice_resource"
				],
			])
		})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/managed_vpc_resource": close({
			endpoint_ip_address_type!: string
			routing_domain?:           string
			security_group_ids?:       [...string]
			subnet_ids!:               [...string]
			tags?: [string]: string
			vpc_identifier!: string
		})

	_#defs:
		"/$defs/authorizer_configuration/$defs/custom_jwt_authorizer/$defs/private_endpoint_overrides/$defs/private_endpoint/$defs/self_managed_lattice_resource": close(
			{resource_configuration_identifier?: string},
		)

	_#defs: "/$defs/filesystem_configuration/$defs/efs_access_point": close({
		access_point_arn!: string
		mount_path!:       string
	})

	_#defs: "/$defs/filesystem_configuration/$defs/s3_files_access_point": close({
		access_point_arn!: string
		mount_path!:       string
	})

	_#defs: "/$defs/filesystem_configuration/$defs/session_storage": close({mount_path!: string})

	_#defs: "/$defs/network_configuration/$defs/network_mode_config": close({
		require_service_s3_endpoint?: bool
		security_groups!:             [...string]
		subnets!:                     [...string]
	})
}
