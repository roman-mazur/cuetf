package res

import "list"

azurerm_stream_analytics_job: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_stream_analytics_job")
	close({
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		job_storage_account?: matchN(1, [#job_storage_account, list.MaxItems(1) & [...#job_storage_account]])
		timeouts?:            #timeouts

		// The compatibility level for this job - which controls certain runtime
		// behaviours of the streaming job.
		compatibility_level?: string

		// The policy for storing stream analytics content.
		content_storage_policy?: string

		// The Data Locale of the Job, which [should be a supported .NET
		// Culture](https://msdn.microsoft.com/library/system.globalization.culturetypes(v=vs.110).aspx).
		data_locale?: string

		// The maximum tolerable delay in seconds where events arriving late could be included.
		events_late_arrival_max_delay_in_seconds?: number

		// The maximum tolerable delay in seconds where out-of-order events can be
		// adjusted to be back in order.
		events_out_of_order_max_delay_in_seconds?: number

		// The policy which should be applied to events which arrive out of order in the input event stream.
		events_out_of_order_policy?: string
		id?:                         string

		// The Job ID assigned by the Stream Analytics Job.
		job_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Stream Analytics Job.
		name!: string

		// The policy which should be applied to events which arrive at the output and
		// cannot be written to the external storage due to being malformed (such as
		// missing column values, column values of wrong type or size).
		output_error_policy?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU Name to use for the Stream Analytics Job.
		sku_name?: string

		// The ID of an existing Stream Analytics Cluster where the Stream Analytics Job should run.
		stream_analytics_cluster_id?: string

		// The number of streaming units that the streaming job uses. A conversion table
		// for V2 streaming units can be found
		// [here](https://learn.microsoft.com/azure/stream-analytics/stream-analytics-streaming-unit-consumption#understand-streaming-unit-conversions-and-where-they-apply).
		streaming_units?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The type of the Stream Analytics Job.
		type?:                 string
		transformation_query!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#job_storage_account: close({
		// The account key for the Azure Storage Account.
		account_key?: string

		// The name of the Azure Storage Account.
		account_name!: string

		// The authentication mode of the Storage Account.
		authentication_mode?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
