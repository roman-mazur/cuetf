package res

import "list"

aws_mskconnect_custom_plugin: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_mskconnect_custom_plugin")
	close({
		location!: matchN(1, [#location, list.MaxItems(1) & list.MinItems(1) & [...#location]])
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		content_type!:    string
		description?:     string
		id?:              string
		latest_revision?: number
		name!:            string
		state?:           string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#location: close({
		s3!: matchN(1, [
			_#defs."/$defs/location/$defs/s3",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/location/$defs/s3"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
	})

	_#defs: "/$defs/location/$defs/s3": close({
		bucket_arn!:     string
		file_key!:       string
		object_version?: string
	})
}
