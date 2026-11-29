package res

import "list"

azurerm_horizondb_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_horizondb_cluster")
	close({
		identity?:              matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		point_in_time_restore?: matchN(1, [#point_in_time_restore, list.MaxItems(1) & [...#point_in_time_restore]])
		read_write_pool!:     matchN(1, [#read_write_pool, list.MaxItems(1) & list.MinItems(1) & [...#read_write_pool]])
		timeouts?:            #timeouts
		administrator_login!: string
		administrator_password?:            string
		administrator_password_wo?:         string
		administrator_password_wo_version?: number
		backup_retention_in_days?:          number
		geo_redundant_backup_enabled?:      bool
		id?:                                string
		location!:                          string
		name!:                              string
		postgresql_version?:                string
		public_network_access?:             string
		resource_group_name!:               string
		tags?: [string]: string
	})

	#identity: close({
		identity_ids!: [...string]
		type!:         string
	})

	#point_in_time_restore: close({
		point_in_time_utc!:           string
		source_horizondb_cluster_id!: string
		source_location?:             string
	})

	#read_write_pool: close({
		compute!: matchN(1, [
			_#defs."/$defs/read_write_pool/$defs/compute",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/read_write_pool/$defs/compute"],
		])
		high_availability_mode!: string
		id?:                     string
		name!:                   string
		node_count!:             number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/read_write_pool/$defs/compute": close({
		generation!: number
		processor!:  string
		vcores!:     number
	})
}
