package data

azurerm_monitor_data_collection_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_monitor_data_collection_rule")
	close({
		timeouts?: #timeouts

		// The resource ID of the Data Collection Endpoint that this rule can be used with.
		data_collection_endpoint_id?: string
		data_flow?: [...close({
			built_in_transform?: string
			destinations?:       [...string]
			output_stream?:      string
			streams?:            [...string]
			transform_kql?:      string
		})]

		// This property is optional and can be omitted if the rule is meant to be used
		// via direct calls to the provisioned endpoint.
		data_sources?: [...close({
			data_import?: [...close({
				event_hub_data_source?: [...close({
					consumer_group?: string
					name?:           string
					stream?:         string
				})]
			})]
			extension?: [...close({
				extension_json?:     string
				extension_name?:     string
				input_data_sources?: [...string]
				name?:               string
				streams?:            [...string]
			})]
			iis_log?: [...close({
				log_directories?: [...string]
				name?:            string
				streams?:         [...string]
			})]
			log_file?: [...close({
				file_patterns?: [...string]
				format?:        string
				name?:          string
				settings?:      [...close({text?: [...close({record_start_timestamp_format?: string})]})]
				streams?:       [...string]
			})]
			performance_counter?: [...close({
				counter_specifiers?:            [...string]
				name?:                          string
				sampling_frequency_in_seconds?: number
				streams?:                       [...string]
			})]
			platform_telemetry?: [...close({
				name?:    string
				streams?: [...string]
			})]
			prometheus_forwarder?: [...close({
				label_include_filter?: [...close({
					label?: string
					value?: string
				})]
				name?:    string
				streams?: [...string]
			})]
			syslog?: [...close({
				facility_names?: [...string]
				log_levels?:     [...string]
				name?:           string
				streams?:        [...string]
			})]
			windows_event_log?: [...close({
				name?:           string
				streams?:        [...string]
				x_path_queries?: [...string]
			})]
			windows_firewall_log?: [...close({
				name?:    string
				streams?: [...string]
			})]
		})]

		// The description of the Data Collection Rule.
		description?: string

		// The immutable ID of the Data Collection Rule.
		immutable_id?: string
		destinations?: [...close({
			azure_monitor_metrics?: [...close({name?: string})]
			event_hub?: [...close({
				event_hub_id?: string
				name?:         string
			})]
			event_hub_direct?: [...close({
				event_hub_id?: string
				name?:         string
			})]
			log_analytics?: [...close({
				name?:                  string
				workspace_resource_id?: string
			})]
			monitor_account?: [...close({
				monitor_account_id?: string
				name?:               string
			})]
			storage_blob?: [...close({
				container_name?:     string
				name?:               string
				storage_account_id?: string
			})]
			storage_blob_direct?: [...close({
				container_name?:     string
				name?:               string
				storage_account_id?: string
			})]
			storage_table_direct?: [...close({
				name?:               string
				storage_account_id?: string
				table_name?:         string
			})]
		})]

		// The kind of the Data Collection Rule. A rule of kind `Linux` does not allow
		// for `windows_event_log` data sources. A rule of kind `Windows` does not
		// allow for `syslog` data sources. If kind is not specified, all kinds of data
		// sources are allowed.
		kind?: string
		id?:   string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The endpoint used for ingesting logs.
		logs_ingestion_endpoint?: string

		// The endpoint used for ingesting metrics.
		metrics_ingestion_endpoint?: string

		// The name of the Data Collection Rule.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		stream_declaration?: [...close({
			column?: [...close({
				name?: string
				type?: string
			})]
			stream_name?: string
		})]
	})

	#timeouts: close({read?: string})
}
