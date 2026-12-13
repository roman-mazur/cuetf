package res

import "list"

azurerm_mssql_virtual_machine_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_virtual_machine_group")
	close({
		timeouts?: #timeouts
		wsfc_domain_profile!: matchN(1, [
			#wsfc_domain_profile,
			list.MaxItems(1) & list.MinItems(1) & [...#wsfc_domain_profile],
		])
		id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for the Microsoft SQL Virtual Machine Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The offer type of the marketplace image cluster to be used by the SQL Virtual Machine Group.
		sql_image_offer!: string

		// The SKU type of the marketplace image cluster to be used by the SQL Virtual Machine Group.
		sql_image_sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#wsfc_domain_profile: close({
		// The account name used for creating cluster.
		cluster_bootstrap_account_name?: string

		// The account name used for operating cluster.
		cluster_operator_account_name?: string

		// The subnet type of the SQL Virtual Machine cluster.
		cluster_subnet_type!: string

		// The fully qualified name of the domain.
		fqdn!: string

		// The organizational Unit path in which the nodes and cluster will be present.
		organizational_unit_path?: string

		// The account name under which SQL service will run on all participating SQL
		// Virtual Machines in the cluster.
		sql_service_account_name?: string

		// The primary key of the Storage Account.
		storage_account_primary_key?: string

		// The SAS URL to the Storage Container of the witness Storage Account.
		storage_account_url?: string
	})
}
