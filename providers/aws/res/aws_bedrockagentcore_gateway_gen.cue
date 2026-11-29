package res

aws_bedrockagentcore_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_bedrockagentcore_gateway")
	close({
		authorizer_configuration?:    matchN(1, [#authorizer_configuration, [...#authorizer_configuration]])
		interceptor_configuration?:   matchN(1, [#interceptor_configuration, [...#interceptor_configuration]])
		policy_engine_configuration?: matchN(1, [#policy_engine_configuration, [...#policy_engine_configuration]])
		protocol_configuration?:      matchN(1, [#protocol_configuration, [...#protocol_configuration]])
		timeouts?:                    #timeouts
		authorizer_type!:             string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		description?:     string
		exception_level?: string
		gateway_arn?:     string
		gateway_id?:      string
		gateway_url?:     string
		kms_key_arn?:     string
		name!:            string
		protocol_type?:   string
		role_arn!:        string
		tags?: [string]:     string
		tags_all?: [string]: string
		workload_identity_details?: [...close({workload_identity_arn?: string})]
	})

	#authorizer_configuration: close({
		custom_jwt_authorizer?: matchN(1, [
			_#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer",
			[..._#defs."/$defs/authorizer_configuration/$defs/custom_jwt_authorizer"],
		])
	})

	#interceptor_configuration: close({
		input_configuration?: matchN(1, [
			_#defs."/$defs/interceptor_configuration/$defs/input_configuration",
			[..._#defs."/$defs/interceptor_configuration/$defs/input_configuration"],
		])
		interceptor?: matchN(1, [
			_#defs."/$defs/interceptor_configuration/$defs/interceptor",
			[..._#defs."/$defs/interceptor_configuration/$defs/interceptor"],
		])
		interception_points!: [...string]
	})

	#policy_engine_configuration: close({
		arn!:  string
		mode!: string
	})

	#protocol_configuration: close({
		mcp?: matchN(1, [
			_#defs."/$defs/protocol_configuration/$defs/mcp",
			[..._#defs."/$defs/protocol_configuration/$defs/mcp"],
		])
	})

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

	_#defs: "/$defs/interceptor_configuration/$defs/input_configuration": close({pass_request_headers!: bool})

	_#defs: "/$defs/interceptor_configuration/$defs/interceptor": close({
		lambda?: matchN(1, [
			_#defs."/$defs/interceptor_configuration/$defs/interceptor/$defs/lambda",
			[..._#defs."/$defs/interceptor_configuration/$defs/interceptor/$defs/lambda"],
		])
	})

	_#defs: "/$defs/interceptor_configuration/$defs/interceptor/$defs/lambda": close({arn!: string})

	_#defs: "/$defs/protocol_configuration/$defs/mcp": close({
		session_configuration?: matchN(1, [
			_#defs."/$defs/protocol_configuration/$defs/mcp/$defs/session_configuration",
			[..._#defs."/$defs/protocol_configuration/$defs/mcp/$defs/session_configuration"],
		])
		streaming_configuration?: matchN(1, [
			_#defs."/$defs/protocol_configuration/$defs/mcp/$defs/streaming_configuration",
			[..._#defs."/$defs/protocol_configuration/$defs/mcp/$defs/streaming_configuration"],
		])
		instructions?:       string
		search_type?:        string
		supported_versions?: [...string]
	})

	_#defs: "/$defs/protocol_configuration/$defs/mcp/$defs/session_configuration": close(
		{session_timeout_in_seconds?: number},
	)

	_#defs: "/$defs/protocol_configuration/$defs/mcp/$defs/streaming_configuration": close(
		{enable_response_streaming?: bool},
	)
}
