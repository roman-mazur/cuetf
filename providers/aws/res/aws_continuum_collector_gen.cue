package res

aws_continuum_collector: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_continuum_collector")
	close({
		kubernetes_cluster_role?: matchN(1, [#kubernetes_cluster_role, [...#kubernetes_cluster_role]])
		timeouts?:                #timeouts
		collector_arn?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:              string
		collector_id?:        string
		config_recorder_arn?: string
		created_at?:          string
		status?:              string
		type?:                string
		updated_at?:          string
	})

	#kubernetes_cluster_role: close({
		// External ID that Continuum presents when assuming `role_arn`. The service
		// does not return this value.
		external_id?: string

		// ARN of the IAM role that Continuum assumes to read Kubernetes cluster context.
		role_arn!: string
	})

	#timeouts: close({
		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		create?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
		// applicable if changes are saved into state before the destroy operation
		// occurs.
		delete?: string
	})
}
