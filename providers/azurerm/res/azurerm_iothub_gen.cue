package res

import "list"

azurerm_iothub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub")
	close({
		cloud_to_device?:  matchN(1, [#cloud_to_device, list.MaxItems(1) & [...#cloud_to_device]])
		fallback_route?:   matchN(1, [#fallback_route, list.MaxItems(1) & [...#fallback_route]])
		file_upload?:      matchN(1, [#file_upload, list.MaxItems(1) & [...#file_upload]])
		identity?:         matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_rule_set?: matchN(1, [#network_rule_set, [...#network_rule_set]])
		sku!:              matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?:         #timeouts
		endpoint?: [...close({
			authentication_type?:        string
			batch_frequency_in_seconds?: number
			connection_string?:          string
			container_name?:             string
			encoding?:                   string
			endpoint_uri?:               string
			entity_path?:                string
			file_name_format?:           string
			identity_id?:                string
			max_chunk_size_in_bytes?:    number
			name?:                       string
			resource_group_name?:        string
			subscription_id?:            string
			type?:                       string
		})]

		// The EventHub compatible endpoint for events data.
		event_hub_events_endpoint?: string
		enrichment?: [...close({
			endpoint_names?: [...string]
			key?:            string
			value?:          string
		})]

		// The EventHub namespace for events data.
		event_hub_events_namespace?: string

		// The EventHub compatible path for events data.
		event_hub_events_path?: string

		// The EventHub compatible endpoint for operational data.
		event_hub_operations_endpoint?: string

		// The EventHub compatible path for operational data.
		event_hub_operations_path?: string

		// The number of device-to-cloud partitions used by backing Event Hubs.
		event_hub_partition_count?: number

		// The Event Hub retention to use in days.
		event_hub_retention_in_days?: number

		// The hostname of the IotHub Resource.
		hostname?: string

		// If false, SAS tokens with Iot hub scoped SAS keys cannot be used for authentication.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The minimum TLS version to support for this hub.
		min_tls_version?: string

		// The name of the IotHub resource.
		name!: string

		// Whether the IotHub resource is accessible from a public network.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		route?: [...close({
			condition?:      string
			enabled?:        bool
			endpoint_names?: [...string]
			name?:           string
			source?:         string
		})]
		shared_access_policy?: [...close({
			key_name?:      string
			permissions?:   string
			primary_key?:   string
			secondary_key?: string
		})]
		type?: string
	})

	#cloud_to_device: close({
		feedback?: matchN(1, [
			_#defs."/$defs/cloud_to_device/$defs/feedback",
			[..._#defs."/$defs/cloud_to_device/$defs/feedback"],
		])

		// The default time to live for cloud-to-device messages, specified as an [ISO
		// 8601 timespan duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		default_ttl?: string

		// The maximum delivery count for cloud-to-device per-device queues.
		max_delivery_count?: number
	})

	#fallback_route: close({
		// The condition that is evaluated to apply the routing rule. For grammar, see:
		// <https://learn.microsoft.com/azure/iot-hub/iot-hub-devguide-query-language>.
		condition?: string

		// Used to specify whether the fallback route is enabled.
		enabled?: bool

		// The endpoints to which messages that satisfy the condition are routed.
		// Currently only 1 endpoint is allowed.
		endpoint_names?: [...string]

		// The source that the routing rule is to be applied to, such as `DeviceMessages`.
		source?: string
	})

	#file_upload: close({
		// The type used to authenticate against the Storage Account.
		authentication_type?: string

		// The connection string for the Azure Storage Account to which files are uploaded.
		connection_string!: string

		// The name of the root container where the files should be uploaded to. The
		// container need not exist but should be creatable using the connection_string
		// specified.
		container_name!: string

		// The period of time for which a file upload notification message is available
		// to consume before it expires, specified as an [ISO 8601 timespan
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). This value must
		// be between 1 minute and 48 hours.
		default_ttl?: string

		// The ID of the User Managed Identity used to authenticate against the Storage Account.
		identity_id?: string

		// The lock duration for the file upload notifications queue, specified as an
		// [ISO 8601 timespan
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). This value must
		// be between 5 and 300 seconds.
		lock_duration?: string

		// The number of times the IoT Hub attempts to deliver a file upload notification message.
		max_delivery_count?: number

		// Used to specify whether file notifications are sent to IoT Hub on upload.
		notifications?: bool

		// The period of time for which the SAS URI generated by IoT Hub for file upload
		// is valid, specified as an [ISO 8601 timespan
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations). This value must
		// be between 1 minute and 24 hours.
		sas_ttl?: string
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

	#network_rule_set: close({
		ip_rule?: matchN(1, [
			_#defs."/$defs/network_rule_set/$defs/ip_rule",
			[..._#defs."/$defs/network_rule_set/$defs/ip_rule"],
		])

		// Whether Network Rule Set is also applied to the BuiltIn EventHub EndPoint of the IotHub.
		apply_to_builtin_eventhub_endpoint?: bool
		default_action?:                     string
	})

	#sku: close({
		// The number of provisioned IoT Hub units.
		capacity!: number

		// The name of the SKU.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/cloud_to_device/$defs/feedback": close({
		// The lock duration for the feedback queue, specified as an [ISO 8601 timespan
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		lock_duration?: string

		// The maximum delivery count for the feedback queue.
		max_delivery_count?: number

		// The retention time for service-bound feedback messages, specified as an [ISO
		// 8601 timespan duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		time_to_live?: string
	})

	_#defs: "/$defs/network_rule_set/$defs/ip_rule": close({
		// The desired action for requests captured by this rule.
		action?: string

		// The IP address range in CIDR notation for the IP rule.
		ip_mask!: string

		// The name of the IP rule.
		name!: string
	})
}
