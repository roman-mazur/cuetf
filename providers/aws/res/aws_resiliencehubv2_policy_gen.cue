package res

aws_resiliencehubv2_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_resiliencehubv2_policy")
	close({
		availability_slo?: matchN(1, [#availability_slo, [...#availability_slo]])
		data_recovery?:    matchN(1, [#data_recovery, [...#data_recovery]])
		multi_az?:         matchN(1, [#multi_az, [...#multi_az]])
		multi_region?:     matchN(1, [#multi_region, [...#multi_region]])
		arn?:              string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		description?:     string
		kms_key_id?:      string
		name!:            string
		sharing_enabled?: bool
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#availability_slo: close({target!: number})

	#data_recovery: close({time_between_backups_in_minutes!: number})

	#multi_az: close({
		disaster_recovery_approach!: string
		rpo_in_minutes?:             number
		rto_in_minutes?:             number
	})

	#multi_region: close({
		disaster_recovery_approach!: string
		rpo_in_minutes?:             number
		rto_in_minutes?:             number
	})
}
