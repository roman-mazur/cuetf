package res

import "list"

aws_appstream_stack: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_appstream_stack")
	close({
		access_endpoints?:     matchN(1, [#access_endpoints, list.MaxItems(4) & [...#access_endpoints]])
		application_settings?: matchN(1, [#application_settings, list.MaxItems(1) & [...#application_settings]])
		storage_connectors?:   matchN(1, [#storage_connectors, [...#storage_connectors]])
		streaming_experience_settings?: matchN(1, [
			#streaming_experience_settings,
			list.MaxItems(1) & [...#streaming_experience_settings],
		])
		user_settings?: matchN(1, [#user_settings, [...#user_settings]])
		arn?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:             string
		created_time?:       string
		description?:        string
		display_name?:       string
		embed_host_domains?: [...string]
		feedback_url?:       string
		id?:                 string
		name!:               string
		redirect_url?:       string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#access_endpoints: close({
		endpoint_type!: string
		vpce_id?:       string
	})

	#application_settings: close({
		enabled!:        bool
		settings_group?: string
	})

	#storage_connectors: close({
		connector_type!:      string
		domains?:             [...string]
		resource_identifier?: string
	})

	#streaming_experience_settings: close({preferred_protocol?: string})

	#user_settings: close({
		action!:     string
		permission!: string
	})
}
