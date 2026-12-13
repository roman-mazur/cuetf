package res

import "list"

azurerm_monitor_data_collection_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_data_collection_rule")
	close({
		data_flow!:          matchN(1, [#data_flow, list.MinItems(1) & [...#data_flow]])
		data_sources?:       matchN(1, [#data_sources, list.MaxItems(1) & [...#data_sources]])
		destinations!:       matchN(1, [#destinations, list.MaxItems(1) & list.MinItems(1) & [...#destinations]])
		identity?:           matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		stream_declaration?: matchN(1, [#stream_declaration, [...#stream_declaration]])
		timeouts?:           #timeouts

		// The resource ID of the Data Collection Endpoint that this rule can be used with.
		data_collection_endpoint_id?: string

		// The description of the Data Collection Rule.
		description?: string
		id?:          string

		// The immutable ID of the Data Collection Rule.
		immutable_id?: string

		// The kind of the Data Collection Rule. A rule of kind `Linux` does not allow
		// for `windows_event_log` data sources, and a rule of kind `Windows` does not
		// allow for `syslog` data sources. If kind is not specified, all kinds of data
		// sources are allowed. A rule of kind `Direct` must use a
		// `data_collection_endpoint_id` if you're sending data to a Log Analytics
		// Workspace configured for Private Link.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The endpoint used for ingesting logs.
		logs_ingestion_endpoint?: string

		// The endpoint used for ingesting metrics.
		metrics_ingestion_endpoint?: string

		// The name which should be used for this Data Collection Rule.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#data_flow: close({
		// The built-in transform to transform stream data.
		built_in_transform?: string

		// A list of destination names. An `azure_monitor_metrics` data source only
		// allows for stream of kind `Microsoft-InsightsMetrics`.
		destinations!: [...string]

		// The output stream of the transform. Only required if the data flow changes
		// data to a different stream.
		output_stream?: string

		// A list of streams.
		streams!: [...string]

		// The KQL query to transform stream data.
		transform_kql?: string
	})

	#data_sources: close({
		data_import?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/data_import",
			list.MaxItems(1) & [..._#defs."/$defs/data_sources/$defs/data_import"],
		])
		extension?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/extension",
			[..._#defs."/$defs/data_sources/$defs/extension"],
		])
		iis_log?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/iis_log",
			[..._#defs."/$defs/data_sources/$defs/iis_log"],
		])
		log_file?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/log_file",
			[..._#defs."/$defs/data_sources/$defs/log_file"],
		])
		performance_counter?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/performance_counter",
			[..._#defs."/$defs/data_sources/$defs/performance_counter"],
		])
		platform_telemetry?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/platform_telemetry",
			[..._#defs."/$defs/data_sources/$defs/platform_telemetry"],
		])
		prometheus_forwarder?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/prometheus_forwarder",
			[..._#defs."/$defs/data_sources/$defs/prometheus_forwarder"],
		])
		syslog?: matchN(1, [_#defs."/$defs/data_sources/$defs/syslog", [..._#defs."/$defs/data_sources/$defs/syslog"]])
		windows_event_log?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/windows_event_log",
			[..._#defs."/$defs/data_sources/$defs/windows_event_log"],
		])
		windows_firewall_log?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/windows_firewall_log",
			[..._#defs."/$defs/data_sources/$defs/windows_firewall_log"],
		])
	})

	#destinations: close({
		azure_monitor_metrics?: matchN(1, [
			_#defs."/$defs/destinations/$defs/azure_monitor_metrics",
			list.MaxItems(1) & [..._#defs."/$defs/destinations/$defs/azure_monitor_metrics"],
		])
		event_hub?: matchN(1, [
			_#defs."/$defs/destinations/$defs/event_hub",
			list.MaxItems(1) & [..._#defs."/$defs/destinations/$defs/event_hub"],
		])
		event_hub_direct?: matchN(1, [
			_#defs."/$defs/destinations/$defs/event_hub_direct",
			list.MaxItems(1) & [..._#defs."/$defs/destinations/$defs/event_hub_direct"],
		])
		log_analytics?: matchN(1, [
			_#defs."/$defs/destinations/$defs/log_analytics",
			[..._#defs."/$defs/destinations/$defs/log_analytics"],
		])
		monitor_account?: matchN(1, [
			_#defs."/$defs/destinations/$defs/monitor_account",
			[..._#defs."/$defs/destinations/$defs/monitor_account"],
		])
		storage_blob?: matchN(1, [
			_#defs."/$defs/destinations/$defs/storage_blob",
			[..._#defs."/$defs/destinations/$defs/storage_blob"],
		])
		storage_blob_direct?: matchN(1, [
			_#defs."/$defs/destinations/$defs/storage_blob_direct",
			[..._#defs."/$defs/destinations/$defs/storage_blob_direct"],
		])
		storage_table_direct?: matchN(1, [
			_#defs."/$defs/destinations/$defs/storage_table_direct",
			[..._#defs."/$defs/destinations/$defs/storage_table_direct"],
		])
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

	#stream_declaration: close({
		column!: matchN(1, [
			_#defs."/$defs/stream_declaration/$defs/column",
			list.MinItems(1) & [..._#defs."/$defs/stream_declaration/$defs/column"],
		])

		// The name of the custom stream. This name should be unique across all
		// `stream_declaration` blocks and must begin with a prefix of `Custom-`.
		stream_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/data_sources/$defs/data_import": close({
		event_hub_data_source!: matchN(1, [
			_#defs."/$defs/data_sources/$defs/data_import/$defs/event_hub_data_source",
			list.MinItems(1) & [..._#defs."/$defs/data_sources/$defs/data_import/$defs/event_hub_data_source"],
		])
	})

	_#defs: "/$defs/data_sources/$defs/data_import/$defs/event_hub_data_source": close({
		// The Event Hub consumer group name.
		consumer_group?: string

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// The stream to collect from Event Hub.
		stream!: string
	})

	_#defs: "/$defs/data_sources/$defs/extension": close({
		// A JSON String which specifies the extension setting.
		extension_json?: string

		// The name of the VM extension.
		extension_name!: string

		// A list of data sources this extension needs data from. An item should be a
		// name of a supported data source which produces only one stream. Supported
		// data sources type: `performance_counter`, `windows_event_log`, and `syslog`.
		input_data_sources?: [...string]

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/iis_log": close({
		// A list of absolute paths where the log files are located.
		log_directories?: [...string]

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/log_file": close({
		settings?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/log_file/$defs/settings",
			list.MaxItems(1) & [..._#defs."/$defs/data_sources/$defs/log_file/$defs/settings"],
		])

		// A list of file patterns where the log files are located. For example, `C:\\JavaLogs\\*.log`.
		file_patterns!: [...string]

		// The data format of the log files.
		format!: string

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/log_file/$defs/settings": close({
		text!: matchN(1, [
			_#defs."/$defs/data_sources/$defs/log_file/$defs/settings/$defs/text",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/data_sources/$defs/log_file/$defs/settings/$defs/text"
			],
		])
	})

	_#defs: "/$defs/data_sources/$defs/log_file/$defs/settings/$defs/text": close({
		// The timestamp format of the text log files.
		record_start_timestamp_format!: string
	})

	_#defs: "/$defs/data_sources/$defs/performance_counter": close({
		// A list of specifier names of the performance counters you want to collect. To
		// get a list of performance counters on Windows, run the command `typeperf`.
		// See [this
		// document](https://learn.microsoft.com/azure/azure-monitor/agents/data-sources-performance-counters#configure-performance-counters)
		// for more information.
		counter_specifiers!: [...string]

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// The number of seconds between consecutive counter measurements (samples).
		// `sampling_frequency_in_seconds` must be equal to `60` seconds for counters
		// collected with `Microsoft-InsightsMetrics` stream.
		sampling_frequency_in_seconds!: number

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/platform_telemetry": close({
		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/prometheus_forwarder": close({
		label_include_filter?: matchN(1, [
			_#defs."/$defs/data_sources/$defs/prometheus_forwarder/$defs/label_include_filter",
			[..._#defs."/$defs/data_sources/$defs/prometheus_forwarder/$defs/label_include_filter"],
		])

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/prometheus_forwarder/$defs/label_include_filter": close({
		// The label of the filter. This label should be unique across all `label_include_filter` block.
		label!: string

		// The value of the filter.
		value!: string
	})

	_#defs: "/$defs/data_sources/$defs/syslog": close({
		// A list of facility names. Use a wildcard `*` to collect logs for all facility names.
		facility_names!: [...string]

		// A list of log levels. Use a wildcard `*` to collect logs for all log levels.
		log_levels!: [...string]

		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/windows_event_log": close({
		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]

		// A list of Windows Event Log queries in XPath expression. See [this
		// document](https://learn.microsoft.com/azure/azure-monitor/agents/data-collection-rule-azure-monitor-agent?tabs=cli#filter-events-using-xpath-queries)
		// for more information.
		x_path_queries!: [...string]
	})

	_#defs: "/$defs/data_sources/$defs/windows_firewall_log": close({
		// The name which should be used for this data source. This name should be
		// unique across all data sources regardless of type within the Data Collection
		// Rule.
		name!: string

		// A list of streams that this data source will be sent to. A stream indicates
		// what schema will be used for this data and usually what table in Log
		// Analytics the data will be sent to.
		streams!: [...string]
	})

	_#defs: "/$defs/destinations/$defs/azure_monitor_metrics": close({
		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string
	})

	_#defs: "/$defs/destinations/$defs/event_hub": close({
		// The resource ID of the Event Hub.
		event_hub_id!: string

		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string
	})

	_#defs: "/$defs/destinations/$defs/event_hub_direct": close({
		// The resource ID of the Event Hub.
		event_hub_id!: string

		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string
	})

	_#defs: "/$defs/destinations/$defs/log_analytics": close({
		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string

		// The ID of a Log Analytic Workspace resource.
		workspace_resource_id!: string
	})

	_#defs: "/$defs/destinations/$defs/monitor_account": close({
		// The resource ID of the Monitor Account.
		monitor_account_id!: string

		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string
	})

	_#defs: "/$defs/destinations/$defs/storage_blob": close({
		// The Storage Container name.
		container_name!: string

		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string

		// The resource ID of the Storage Account.
		storage_account_id!: string
	})

	_#defs: "/$defs/destinations/$defs/storage_blob_direct": close({
		// The Storage Container name.
		container_name!: string

		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string

		// The resource ID of the Storage Account.
		storage_account_id!: string
	})

	_#defs: "/$defs/destinations/$defs/storage_table_direct": close({
		// The name which should be used for this destination. This name should be
		// unique across all destinations regardless of type within the Data Collection
		// Rule.
		name!: string

		// The resource ID of the Storage Account.
		storage_account_id!: string

		// The Storage Table name.
		table_name!: string
	})

	_#defs: "/$defs/stream_declaration/$defs/column": close({
		// The name of the column.
		name!: string

		// The type of the column data.
		type!: string
	})
}
