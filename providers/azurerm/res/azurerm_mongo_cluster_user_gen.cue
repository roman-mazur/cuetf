package res

import "list"

azurerm_mongo_cluster_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mongo_cluster_user")
	close({
		role!:     matchN(1, [#role, list.MinItems(1) & [...#role]])
		timeouts?: #timeouts
		id?:       string

		// The identity provider type for the Mongo Cluster User.
		identity_provider_type!: string

		// The ID of the Mongo Cluster.
		mongo_cluster_id!: string

		// The Object ID of the Entra ID User or Service Principal.
		object_id!: string

		// The principal type for the Mongo Cluster User.
		principal_type!: string
	})

	#role: close({
		// The name of the database to which the role will be applied.
		database!: string

		// The role name.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
