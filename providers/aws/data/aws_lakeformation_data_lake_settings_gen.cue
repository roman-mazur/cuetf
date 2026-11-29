package data

aws_lakeformation_data_lake_settings: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_lakeformation_data_lake_settings")
	close({
		admins?:                                [...string]
		allow_external_data_filtering?:         bool
		allow_full_table_external_data_access?: bool
		authorized_session_tag_value_list?:     [...string]
		catalog_id?:                            string
		create_database_default_permissions?: [...close({
			permissions?: [...string]
			principal?:   string
		})]
		create_table_default_permissions?: [...close({
			permissions?: [...string]
			principal?:   string
		})]
		external_data_filtering_allow_list?: [...string]
		id?:                                 string
		parameters?: [string]: string
		read_only_admins?: [...string]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                  string
		trusted_resource_owners?: [...string]
	})
}
