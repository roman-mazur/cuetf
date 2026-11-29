package res

import "list"

aws_glue_partition_index: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_glue_partition_index")
	close({
		partition_index!: matchN(1, [#partition_index, list.MaxItems(1) & list.MinItems(1) & [...#partition_index]])
		timeouts?:        #timeouts
		catalog_id?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		database_name!: string
		id?:            string
		table_name!:    string
	})

	#partition_index: close({
		index_name?:   string
		index_status?: string
		keys?:         [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
	})
}
