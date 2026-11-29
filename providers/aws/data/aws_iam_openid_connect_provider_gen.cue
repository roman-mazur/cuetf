package data

aws_iam_openid_connect_provider: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_iam_openid_connect_provider")
	close({
		arn?:            string
		client_id_list?: [...string]
		id?:             string
		tags?: [string]: string
		thumbprint_list?: [...string]
		url?:             string
	})
}
