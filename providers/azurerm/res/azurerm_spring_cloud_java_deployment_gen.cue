package res

import "list"

azurerm_spring_cloud_java_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_java_deployment")
	close({
		quota?:    matchN(1, [#quota, list.MaxItems(1) & [...#quota]])
		timeouts?: #timeouts

		// The environment variables of the Spring Cloud Deployment as a map of key-value pairs.
		environment_variables?: [string]: string
		id?: string

		// The required instance count of the Spring Cloud Deployment.
		instance_count?: number

		// The jvm option of the Spring Cloud Deployment.
		jvm_options?: string

		// The name of the Spring Cloud Deployment.
		name!: string

		// The runtime version of the Spring Cloud Deployment.
		runtime_version?: string

		// The ID of the Spring Cloud Application in which to create the Deployment.
		spring_cloud_app_id!: string
	})

	#quota: close({
		// The required CPU of the Spring Cloud Deployment.
		cpu?: string

		// The required memory size of the Spring Cloud Deployment.
		memory?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
