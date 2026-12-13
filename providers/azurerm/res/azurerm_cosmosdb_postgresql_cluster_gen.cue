package res

import "list"

azurerm_cosmosdb_postgresql_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_postgresql_cluster")
	close({
		maintenance_window?:           matchN(1, [#maintenance_window, list.MaxItems(1) & [...#maintenance_window]])
		timeouts?:                     #timeouts
		administrator_login_password?: string

		// The Azure Region in which to provision the resource.
		location!:      string
		citus_version?: string

		// The availability zone to deploy to.
		preferred_primary_zone?:               string
		coordinator_public_ip_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!:        string
		coordinator_server_edition?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		coordinator_storage_quota_in_mb?: number
		coordinator_vcore_count?:         number
		earliest_restore_time?:           string
		ha_enabled?:                      bool
		id?:                              string
		name!:                            string
		node_count!:                      number
		node_public_ip_access_enabled?:   bool
		node_server_edition?:             string
		node_storage_quota_in_mb?:        number
		node_vcores?:                     number
		point_in_time_in_utc?:            string
		servers?: [...close({
			fqdn?: string
			name?: string
		})]
		shards_on_coordinator_enabled?: bool
		source_location?:               string
		source_resource_id?:            string
		sql_version?:                   string
	})

	#maintenance_window: close({
		day_of_week?:  number
		start_hour?:   number
		start_minute?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
