package res

import "list"

aws_ecrpublic_repository: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_ecrpublic_repository")
	close({
		catalog_data?: matchN(1, [#catalog_data, list.MaxItems(1) & [...#catalog_data]])
		timeouts?:     #timeouts
		arn?:          string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		force_destroy?:   bool
		id?:              string
		registry_id?:     string
		repository_name!: string
		repository_uri?:  string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#catalog_data: close({
		about_text?:        string
		architectures?:     [...string]
		description?:       string
		logo_image_blob?:   string
		operating_systems?: [...string]
		usage_text?:        string
	})

	#timeouts: close({delete?: string})
}
