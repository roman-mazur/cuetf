package res

import "list"

aws_codestarnotifications_notification_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_codestarnotifications_notification_rule")
	close({
		target?: matchN(1, [#target, list.MaxItems(10) & [...#target]])
		arn?:    string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:         string
		detail_type!:    string
		event_type_ids!: [...string]
		id?:             string
		name!:           string
		resource!:       string
		status?:         string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#target: close({
		address!: string
		status?:  string
		type?:    string
	})
}
