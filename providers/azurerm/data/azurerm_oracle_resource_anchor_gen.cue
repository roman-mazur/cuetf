package data

azurerm_oracle_resource_anchor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_oracle_resource_anchor")
	close({
		timeouts?: #timeouts
		id?:       string

		// Oracle Cloud Infrastructure compartment
		// [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm)
		// which was created or linked by customer with Resource Anchor.
		linked_compartment_id?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Oracle Resource Anchor.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
