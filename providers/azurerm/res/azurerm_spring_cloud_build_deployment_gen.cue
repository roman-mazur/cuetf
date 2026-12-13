package res

import "list"

azurerm_spring_cloud_build_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_build_deployment")
	close({
		quota?:    matchN(1, [#quota, list.MaxItems(1) & [...#quota]])
		timeouts?: #timeouts

		// A JSON object that contains the addon configurations of the Spring Cloud Build Deployment.
		addon_json?: string

		// A list of Spring Cloud Application Performance Monitoring IDs.
		application_performance_monitoring_ids?: [...string]

		// The ID of the Spring Cloud Build Result.
		build_result_id!: string

		// The environment variables of the Spring Cloud Deployment as a map of key-value pairs.
		environment_variables?: [string]: string
		id?: string

		// The required instance count of the Spring Cloud Deployment.
		instance_count?: number

		// The name which should be used for this Spring Cloud Build Deployment.
		name!: string

		// The ID of the Spring Cloud Service.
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
