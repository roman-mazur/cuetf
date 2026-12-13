package res

aws_continuum_integration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_continuum_integration")
	close({
		provider_configuration?: matchN(1, [#provider_configuration, [...#provider_configuration]])
		arn?:                    string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:           string
		created_at?:       string
		id?:               string
		integration_type?: string
		name!:             string
		updated_at?:       string
	})

	#provider_configuration: close({
		github?: matchN(1, [
			_#defs."/$defs/provider_configuration/$defs/github",
			[..._#defs."/$defs/provider_configuration/$defs/github"],
		])
		gitlab?: matchN(1, [
			_#defs."/$defs/provider_configuration/$defs/gitlab",
			[..._#defs."/$defs/provider_configuration/$defs/gitlab"],
		])
		s3?: matchN(1, [
			_#defs."/$defs/provider_configuration/$defs/s3",
			[..._#defs."/$defs/provider_configuration/$defs/s3"],
		])
	})

	_#defs: "/$defs/provider_configuration/$defs/github": close({
		authorization?: matchN(1, [
			_#defs."/$defs/provider_configuration/$defs/github/$defs/authorization",
			[..._#defs."/$defs/provider_configuration/$defs/github/$defs/authorization"],
		])
		organization_name?: string
	})

	_#defs: "/$defs/provider_configuration/$defs/github/$defs/authorization": close({
		authorization_code!: string
		redirect_url?:       string
		state!:              string
	})

	_#defs: "/$defs/provider_configuration/$defs/gitlab": close({
		access_token!:   string
		expires_at?:     string
		instance_url!:   string
		target_path!:    string
		target_type!:    string
		token_rotation?: string
	})

	_#defs: "/$defs/provider_configuration/$defs/s3": close({
		bucket!:      string
		external_id!: string
		role_arn!:    string
	})
}
