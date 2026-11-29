package res

import "list"

aws_media_convert_queue: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_media_convert_queue")
	close({
		reservation_plan_settings?: matchN(1, [
			#reservation_plan_settings,
			list.MaxItems(1) & [...#reservation_plan_settings],
		])
		arn?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		concurrent_jobs?: number
		description?:     string
		id?:              string
		name!:            string
		pricing_plan?:    string
		status?:          string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#reservation_plan_settings: close({
		commitment!:     string
		renewal_type!:   string
		reserved_slots!: number
	})
}
