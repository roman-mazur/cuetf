package res

import "list"

aws_ssm_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_ssm_association")
	close({
		output_location?:             matchN(1, [#output_location, list.MaxItems(1) & [...#output_location]])
		targets?:                     matchN(1, [#targets, list.MaxItems(5) & [...#targets]])
		apply_only_at_cron_interval?: bool

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                           string
		arn?:                              string
		association_id?:                   string
		association_name?:                 string
		automation_target_parameter_name?: string
		calendar_names?:                   [...string]
		compliance_severity?:              string
		document_version?:                 string
		id?:                               string
		max_concurrency?:                  string
		max_errors?:                       string
		name!:                             string
		parameters?: [string]: string
		schedule_expression?: string
		sync_compliance?:     string
		tags?: [string]:     string
		tags_all?: [string]: string
		wait_for_success_timeout_seconds?: number
	})

	#output_location: close({
		s3_bucket_name!: string
		s3_key_prefix?:  string
		s3_region?:      string
	})

	#targets: close({
		key!:    string
		values!: [...string]
	})
}
