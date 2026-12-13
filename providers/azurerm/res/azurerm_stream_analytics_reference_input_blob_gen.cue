package res

import "list"

azurerm_stream_analytics_reference_input_blob: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_reference_input_blob")
	close({
		serialization!: matchN(1, [#serialization, list.MaxItems(1) & list.MinItems(1) & [...#serialization]])
		timeouts?:      #timeouts

		// The authentication mode for the Stream Analytics Reference Input.
		authentication_mode?: string

		// The date format. Wherever `{date}` appears in `path_pattern`, the value of
		// this property is used as the date format instead.
		date_format!: string
		id?:          string

		// The name of the Reference Input Blob.
		name!: string

		// The blob path pattern. Not a regular expression. It represents a pattern
		// against which blob names will be matched to determine whether they should be
		// included as input or output to the job.
		path_pattern!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Access Key which should be used to connect to this Storage Account.
		storage_account_key?: string

		// The name of the Storage Account that has the blob container with reference data.
		storage_account_name!: string

		// The name of the Container within the Storage Account.
		storage_container_name!: string

		// The name of the Stream Analytics Job.
		stream_analytics_job_name!: string

		// The time format. Wherever `{time}` appears in `path_pattern`, the value of
		// this property is used as the time format instead.
		time_format!: string
	})

	#serialization: close({
		// The encoding of the incoming data in the case of input and the encoding of
		// outgoing data in the case of output. It currently can only be set to `UTF8`.
		encoding?: string

		// The delimiter that will be used to separate comma-separated value (CSV) records.
		field_delimiter?: string

		// The serialization format to use.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
