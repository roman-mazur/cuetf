package data

aws_resourcegroupstaggingapi_required_tags: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_resourcegroupstaggingapi_required_tags")
	close({
		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
		required_tags?: [...close({
			cloud_formation_resource_types?: [...string]
			reporting_tag_keys?:             [...string]
			resource_type?:                  string
		})]
	})
}
