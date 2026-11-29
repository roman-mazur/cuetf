package res

aws_transcribe_vocabulary: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_transcribe_vocabulary")
	close({
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		download_uri?:  string
		id?:            string
		language_code!: string
		phrases?:       [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		vocabulary_file_uri?: string
		vocabulary_name!:     string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
