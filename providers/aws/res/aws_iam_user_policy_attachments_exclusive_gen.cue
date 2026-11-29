package res

aws_iam_user_policy_attachments_exclusive: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_iam_user_policy_attachments_exclusive")
	close({
		policy_arns!: [...string]
		user_name!:   string
	})
}
