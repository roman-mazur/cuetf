package res

import "list"

aws_lakeformation_resource_lf_tags: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_lakeformation_resource_lf_tags")
	close({
		database?:           matchN(1, [#database, list.MaxItems(1) & [...#database]])
		lf_tag!:             matchN(1, [#lf_tag, list.MinItems(1) & [...#lf_tag]])
		table?:              matchN(1, [#table, list.MaxItems(1) & [...#table]])
		table_with_columns?: matchN(1, [#table_with_columns, list.MaxItems(1) & [...#table_with_columns]])
		timeouts?:           #timeouts
		catalog_id?:         string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
		id?:     string
	})

	#database: close({
		catalog_id?: string
		name!:       string
	})

	#lf_tag: close({
		catalog_id?: string
		key!:        string
		value!:      string
	})

	#table: close({
		catalog_id?:    string
		database_name!: string
		name?:          string
		wildcard?:      bool
	})

	#table_with_columns: close({
		catalog_id?:            string
		column_names?:          [...string]
		database_name!:         string
		excluded_column_names?: [...string]
		name!:                  string
		wildcard?:              bool
	})

	#timeouts: close({
		create?: string
		delete?: string
	})
}
