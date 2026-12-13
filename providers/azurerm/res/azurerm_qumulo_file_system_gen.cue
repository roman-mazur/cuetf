package res

azurerm_qumulo_file_system: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_qumulo_file_system")
	close({
		timeouts?: #timeouts

		// The initial administrator password of the Azure Native Qumulo Scalable File System.
		admin_password!: string

		// The email address used for the Azure Native Qumulo Scalable File System.
		email!: string
		id?:    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Azure Native Qumulo Scalable File System resource.
		name!: string

		// The marketplace offer ID.
		offer_id?: string

		// The marketplace plan ID.
		plan_id?: string

		// The marketplace publisher ID.
		publisher_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The storage SKU.
		storage_sku!: string

		// The delegated subnet ID for VNet injection.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The availability zone to deploy to.
		zone!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
