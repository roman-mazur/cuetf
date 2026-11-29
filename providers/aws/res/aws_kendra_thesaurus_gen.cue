package res

import "list"

aws_kendra_thesaurus: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_kendra_thesaurus")
	close({
		source_s3_path!: matchN(1, [#source_s3_path, list.MaxItems(1) & list.MinItems(1) & [...#source_s3_path]])
		timeouts?:       #timeouts
		arn?:            string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:      string
		description?: string
		id?:          string
		index_id!:    string
		name!:        string
		role_arn!:    string
		status?:      string
		tags?: [string]:     string
		tags_all?: [string]: string
		thesaurus_id?: string
	})

	#source_s3_path: close({
		bucket!: string
		key!:    string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
