package res

import "list"

azurerm_horizondb_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_horizondb_cluster")
	close({
		identity?:              matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		point_in_time_restore?: matchN(1, [#point_in_time_restore, list.MaxItems(1) & [...#point_in_time_restore]])
		read_write_pool!: matchN(1, [#read_write_pool, list.MaxItems(1) & list.MinItems(1) & [...#read_write_pool]])
		timeouts?:        #timeouts

		// The PostgreSQL administrator login name.
		administrator_login!: string

		// The PostgreSQL administrator password.
		administrator_password?: string

		// The PostgreSQL administrator password.
		administrator_password_wo?: string

		// A positive integer used to trigger an update for `administrator_password_wo`.
		// Increment this value when updating the write-only password.
		administrator_password_wo_version?: number

		// The backup retention period in days.
		backup_retention_in_days?: number

		// Whether `geo redundant backup` is enabled.
		geo_redundant_backup_enabled?: bool
		id?:                           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the HorizonDB Cluster.
		name!: string

		// The PostgreSQL major version.
		postgresql_version?: string

		// The public network access setting for the HorizonDB Cluster.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#point_in_time_restore: close({
		// The restore timestamp in RFC3339 format.
		point_in_time_utc!: string

		// The ID of the source HorizonDB Cluster.
		source_horizondb_cluster_id!: string

		// The Azure Region of the source HorizonDB Cluster.
		source_location?: string
	})

	#read_write_pool: close({
		compute!: matchN(1, [
			_#defs."/$defs/read_write_pool/$defs/compute",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/read_write_pool/$defs/compute"],
		])

		// The high-availability mode.
		high_availability_mode!: string

		// The ID of the HorizonDB Pool.
		id?: string

		// The name of the Pool.
		name!: string

		// The number of nodes allocated to the Pool.
		node_count!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/read_write_pool/$defs/compute": close({
		// The compute generation.
		generation!: number

		// The processor type.
		processor!: string

		// The provisioned compute capacity in vCores.
		vcores!: number
	})
}
