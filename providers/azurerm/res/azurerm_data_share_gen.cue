package res

import "list"

azurerm_data_share: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_share")
	close({
		snapshot_schedule?: matchN(1, [#snapshot_schedule, list.MaxItems(1) & [...#snapshot_schedule]])
		timeouts?:          #timeouts

		// The ID of the Data Share Account in which the Data Share is created.
		account_id!: string

		// The Data Share's description.
		description?: string
		id?:          string

		// The kind of the Data Share.
		kind!: string

		// The name which should be used for this Data Share.
		name!: string

		// The terms of the Data Share.
		terms?: string
	})

	#snapshot_schedule: close({
		// The name of the snapshot schedule.
		name!: string

		// The interval of the synchronization with the source data.
		recurrence!: string

		// The synchronization with the source data's start time.
		start_time!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
