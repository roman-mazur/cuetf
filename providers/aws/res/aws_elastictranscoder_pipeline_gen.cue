package res

import "list"

aws_elastictranscoder_pipeline: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_elastictranscoder_pipeline")
	close({
		content_config?:               matchN(1, [#content_config, list.MaxItems(1) & [...#content_config]])
		content_config_permissions?:   matchN(1, [#content_config_permissions, [...#content_config_permissions]])
		notifications?:                matchN(1, [#notifications, list.MaxItems(1) & [...#notifications]])
		thumbnail_config?:             matchN(1, [#thumbnail_config, list.MaxItems(1) & [...#thumbnail_config]])
		thumbnail_config_permissions?: matchN(1, [#thumbnail_config_permissions, [...#thumbnail_config_permissions]])
		arn?:                          string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		aws_kms_key_arn?: string
		id?:              string
		input_bucket!:    string
		name?:            string
		output_bucket?:   string
		role!:            string
	})

	#content_config: close({
		bucket?:        string
		storage_class?: string
	})

	#content_config_permissions: close({
		access?:       [...string]
		grantee?:      string
		grantee_type?: string
	})

	#notifications: close({
		completed?:   string
		error?:       string
		progressing?: string
		warning?:     string
	})

	#thumbnail_config: close({
		bucket?:        string
		storage_class?: string
	})

	#thumbnail_config_permissions: close({
		access?:       [...string]
		grantee?:      string
		grantee_type?: string
	})
}
