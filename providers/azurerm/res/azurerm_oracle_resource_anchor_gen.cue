package res

azurerm_oracle_resource_anchor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_resource_anchor")
	close({
		timeouts?: #timeouts
		id?:       string

		// Oracle Cloud Infrastructure compartment
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// which was created or linked by customer with Resource Anchor.
		linked_compartment_id?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name which should be used for this Oracle Resource Anchor.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
