package res

aws_opensearchserverless_security_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_opensearchserverless_security_config")
	close({
		iam_federation_options?:      matchN(1, [#iam_federation_options, [...#iam_federation_options]])
		iam_identity_center_options?: matchN(1, [#iam_identity_center_options, [...#iam_identity_center_options]])
		saml_options?:                matchN(1, [#saml_options, [...#saml_options]])

		// Version of the configuration.
		config_version?: string

		// Description of the security configuration.
		description?: string
		id?:          string

		// Name of the policy.
		name!: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string

		// Type of configuration. Valid values: `saml`, `iamidentitycenter` or `iamfederation`.
		type!: string
	})

	#iam_federation_options: close({
		// Group attribute.
		group_attribute?: string

		// User attribute.
		user_attribute?: string
	})

	#iam_identity_center_options: close({
		// Group attribute.
		group_attribute?: string

		// Instance ARN.
		instance_arn!: string

		// User attribute.
		user_attribute?: string
	})

	#saml_options: close({
		// Group attribute for this SAML integration.
		group_attribute?: string

		// The XML IdP metadata file generated from your identity provider.
		metadata!: string

		// Session timeout, in minutes. Minimum is 5 minutes and maximum is 720 minutes
		// (12 hours). Default is 60 minutes.
		session_timeout?: number

		// User attribute for this SAML integration.
		user_attribute?: string
	})
}
