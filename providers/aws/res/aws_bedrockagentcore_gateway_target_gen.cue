package res

aws_bedrockagentcore_gateway_target: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_bedrockagentcore_gateway_target")
	close({
		credential_provider_configuration?: matchN(1, [
			#credential_provider_configuration,
			[...#credential_provider_configuration],
		])
		metadata_configuration?: matchN(1, [#metadata_configuration, [...#metadata_configuration]])
		private_endpoint?:       matchN(1, [#private_endpoint, [...#private_endpoint]])
		target_configuration?:   matchN(1, [#target_configuration, [...#target_configuration]])
		timeouts?:               #timeouts
		description?:            string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:             string
		gateway_identifier!: string
		name!:               string
		target_id?:          string
	})

	#credential_provider_configuration: close({
		api_key?: matchN(1, [
			_#defs."/$defs/credential_provider_configuration/$defs/api_key",
			[..._#defs."/$defs/credential_provider_configuration/$defs/api_key"],
		])
		caller_iam_credentials?: matchN(1, [
			_#defs."/$defs/credential_provider_configuration/$defs/caller_iam_credentials",
			[..._#defs."/$defs/credential_provider_configuration/$defs/caller_iam_credentials"],
		])
		gateway_iam_role?: matchN(1, [
			_#defs."/$defs/credential_provider_configuration/$defs/gateway_iam_role",
			[..._#defs."/$defs/credential_provider_configuration/$defs/gateway_iam_role"],
		])
		jwt_passthrough?: matchN(1, [
			_#defs."/$defs/credential_provider_configuration/$defs/jwt_passthrough",
			[..._#defs."/$defs/credential_provider_configuration/$defs/jwt_passthrough"],
		])
		oauth?: matchN(1, [
			_#defs."/$defs/credential_provider_configuration/$defs/oauth",
			[..._#defs."/$defs/credential_provider_configuration/$defs/oauth"],
		])
	})

	#metadata_configuration: close({
		// A list of URL query parameters that are allowed to be propagated from
		// incoming gateway URL to the target.
		allowed_query_parameters?: [...string]

		// A list of HTTP headers that are allowed to be propagated from incoming client
		// requests to the target.
		allowed_request_headers?: [...string]

		// A list of HTTP headers that are allowed to be propagated from the target
		// response back to the client.
		allowed_response_headers?: [...string]
	})

	#private_endpoint: close({
		managed_vpc_resource?: matchN(1, [
			_#defs."/$defs/private_endpoint/$defs/managed_vpc_resource",
			[..._#defs."/$defs/private_endpoint/$defs/managed_vpc_resource"],
		])
		self_managed_lattice_resource?: matchN(1, [
			_#defs."/$defs/private_endpoint/$defs/self_managed_lattice_resource",
			[..._#defs."/$defs/private_endpoint/$defs/self_managed_lattice_resource"],
		])
	})

	#target_configuration: close({
		http?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http",
			[..._#defs."/$defs/target_configuration/$defs/http"],
		])
		inference?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference",
			[..._#defs."/$defs/target_configuration/$defs/inference"],
		])
		mcp?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp",
			[..._#defs."/$defs/target_configuration/$defs/mcp"],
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

	_#defs: "/$defs/credential_provider_configuration/$defs/api_key": close({
		credential_location?:       string
		credential_parameter_name?: string
		credential_prefix?:         string
		provider_arn!:              string
	})

	_#defs: "/$defs/credential_provider_configuration/$defs/caller_iam_credentials": close({
		region?:  string
		service!: string
	})

	_#defs: "/$defs/credential_provider_configuration/$defs/gateway_iam_role": close({
		// AWS Region used for SigV4 signing of upstream requests. Defaults to the
		// gateway's Region when omitted. Only meaningful when `service` is set.
		region?: string

		// The target AWS service name used for SigV4 signing of upstream requests.
		// Required when calling SigV4-protected endpoints such as another Bedrock
		// AgentCore Runtime (use `bedrock-agentcore`). Omit for non-SigV4
		// IAM-role-based authentication.
		service?: string
	})

	_#defs: "/$defs/credential_provider_configuration/$defs/jwt_passthrough": close({})

	_#defs: "/$defs/credential_provider_configuration/$defs/oauth": close({
		custom_parameters?: [string]: string

		// The URL where the end user's browser is redirected after obtaining the
		// authorization code. Required when grant_type is AUTHORIZATION_CODE.
		default_return_url?: string

		// The OAuth grant type. Valid values are AUTHORIZATION_CODE and CLIENT_CREDENTIALS.
		grant_type?:   string
		provider_arn!: string
		scopes!:       [...string]
	})

	_#defs: "/$defs/private_endpoint/$defs/managed_vpc_resource": close({
		endpoint_ip_address_type!: string
		routing_domain?:           string
		security_group_ids?:       [...string]
		subnet_ids!:               [...string]
		tags?: [string]: string
		vpc_identifier!: string
	})

	_#defs: "/$defs/private_endpoint/$defs/self_managed_lattice_resource": close(
		{resource_configuration_identifier?: string},
	)

	_#defs: "/$defs/target_configuration/$defs/http": close({
		agentcore_runtime?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime"],
		])
		passthrough?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/agentcore_runtime": close({
		schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema"],
		])
		arn!:       string
		qualifier?: string
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema": close({
		source?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/inline_payload",
			[
				..._#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/inline_payload"
			],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/s3",
			[
				..._#defs."/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/s3"
			],
		])
	})

	_#defs:
		"/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/inline_payload": close(
			{payload!: string},
		)

	_#defs: "/$defs/target_configuration/$defs/http/$defs/agentcore_runtime/$defs/schema/$defs/source/$defs/s3": close({
		bucket_owner_account_id?: string
		uri?:                     string
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough": close({
		schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema"],
		])
		stickiness_configuration?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/stickiness_configuration",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/stickiness_configuration"],
		])
		endpoint!:                                   string
		protocol_type!:                              string
		static_query_parameter_conflict_resolution?: string
		static_query_parameters?: [string]: string
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema": close({
		source?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/inline_payload",
			[
				..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/inline_payload"
			],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/s3",
			[..._#defs."/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/s3"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/inline_payload": close(
		{payload!: string},
	)

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/schema/$defs/source/$defs/s3": close({
		bucket_owner_account_id?: string
		uri?:                     string
	})

	_#defs: "/$defs/target_configuration/$defs/http/$defs/passthrough/$defs/stickiness_configuration": close({
		composite_identifier?: [...string]
		identifier!:           string
		timeout?:              number
	})

	_#defs: "/$defs/target_configuration/$defs/inference": close({
		connector?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/connector",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/connector"],
		])
		provider?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/provider",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/provider"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/connector": close({
		source?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/connector/$defs/source",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/connector/$defs/source"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/connector/$defs/source": close({connector_id!: string})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/provider": close({
		model_mapping?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping"],
		])
		operation?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation"],
		])
		endpoint!: string
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping": close({
		provider_prefix?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping/$defs/provider_prefix",
			[
				..._#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping/$defs/provider_prefix"
			],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/provider/$defs/model_mapping/$defs/provider_prefix": close({
		separator?: string
		strip?:     bool
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation": close({
		model?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation/$defs/model",
			[..._#defs."/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation/$defs/model"],
		])
		path!:          string
		provider_path?: string
	})

	_#defs: "/$defs/target_configuration/$defs/inference/$defs/provider/$defs/operation/$defs/model": close(
		{model!: string},
	)

	_#defs: "/$defs/target_configuration/$defs/mcp": close({
		api_gateway?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway"],
		])
		connector?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/connector",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/connector"],
		])
		lambda?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda"],
		])
		mcp_server?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server"],
		])
		open_api_schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema"],
		])
		smithy_model?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/api_gateway": close({
		api_gateway_tool_configuration?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration"],
		])
		rest_api_id!: string
		stage!:       string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration": close({
		tool_filter?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_filter",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_filter"
			],
		])
		tool_override?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_override",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_override"
			],
		])
	})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_filter": close({
			filter_path!: string
			methods!:     [...string]
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/api_gateway/$defs/api_gateway_tool_configuration/$defs/tool_override": close({
			description?: string
			method!:      string
			name!:        string
			path!:        string
		})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/connector": close({
		configuration?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration"],
		])
		source?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/source",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/source"],
		])
		enabled?: [...string]
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration": close({
		parameter_override?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration/$defs/parameter_override",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration/$defs/parameter_override"
			],
		])
		description?:      string
		name!:             string
		parameter_values?: string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/configuration/$defs/parameter_override": close({
		description?: string
		path!:        string
		visible?:     bool
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/connector/$defs/source": close({
		connector_id!: string
		version?:      string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/lambda": close({
		tool_schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema"],
		])
		lambda_arn!: string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload"],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/s3",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/s3"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload": close({
		input_schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema"
			],
		])
		output_schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema"
			],
		])
		description!: string
		name!:        string
	})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/items": close({
			description?:     string
			items_json?:      string
			properties_json?: string
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/items/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/property"
				],
			])
			description?: string
			name!:        string
			required?:    bool
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/items": close({
			description?:     string
			items_json?:      string
			properties_json?: string
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/items/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/input_schema/$defs/property/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/items": close({
			description?:     string
			items_json?:      string
			properties_json?: string
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/items/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/property"
				],
			])
			description?: string
			name!:        string
			required?:    bool
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items": close({
			items?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/items",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/items"
				],
			])
			property?: matchN(1, [
				_#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/property",
				[
					..._#defs."/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/property"
				],
			])
			description?: string
			type!:        string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/items": close({
			description?:     string
			items_json?:      string
			properties_json?: string
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/items/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs:
		"/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/inline_payload/$defs/output_schema/$defs/property/$defs/property": close({
			description?:     string
			items_json?:      string
			name!:            string
			properties_json?: string
			required?:        bool
			type!:            string
		})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/lambda/$defs/tool_schema/$defs/s3": close({
		bucket_owner_account_id?: string
		uri?:                     string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/mcp_server": close({
		mcp_tool_schema?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema"],
		])
		endpoint!:          string
		listing_mode?:      string
		resource_priority?: number
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/inline_payload",
			[
				..._#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/inline_payload"
			],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/s3",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/s3"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/inline_payload": close(
		{payload!: string},
	)

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/mcp_server/$defs/mcp_tool_schema/$defs/s3": close({
		bucket_owner_account_id?: string
		uri!:                     string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/open_api_schema": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/inline_payload",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/inline_payload"],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/s3",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/s3"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/inline_payload": close(
		{payload!: string},
	)

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/open_api_schema/$defs/s3": close({
		bucket_owner_account_id?: string
		uri?:                     string
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/smithy_model": close({
		inline_payload?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/inline_payload",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/inline_payload"],
		])
		s3?: matchN(1, [
			_#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/s3",
			[..._#defs."/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/s3"],
		])
	})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/inline_payload": close({payload!: string})

	_#defs: "/$defs/target_configuration/$defs/mcp/$defs/smithy_model/$defs/s3": close({
		bucket_owner_account_id?: string
		uri?:                     string
	})
}
