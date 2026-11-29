package data

aws_redshift_orderable_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_redshift_orderable_cluster")
	close({
		availability_zones?:   [...string]
		cluster_type?:         string
		cluster_version?:      string
		id?:                   string
		node_type?:            string
		preferred_node_types?: [...string]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
	})
}
