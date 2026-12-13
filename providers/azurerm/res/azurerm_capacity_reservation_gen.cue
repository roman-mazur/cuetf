package res

import "list"

azurerm_capacity_reservation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_capacity_reservation")
	close({
		sku!:      matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?: #timeouts

		// The ID of the Capacity Reservation Group where the Capacity Reservation exists.
		capacity_reservation_group_id!: string
		id?:                            string

		// The name of this Capacity Reservation.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The availability zone to deploy to.
		zone?: string
	})

	#sku: close({
		// The number of instances to be reserved.
		capacity!: number

		// Name of the SKU, such as `Standard_F2`.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
