package res

import "list"

azurerm_spring_cloud_container_deployment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_container_deployment")
	close({
		quota?:    matchN(1, [#quota, list.MaxItems(1) & [...#quota]])
		timeouts?: #timeouts

		// A JSON object that contains the addon configurations of the Spring Cloud Container Deployment.
		addon_json?: string

		// A list of Spring Cloud Application Performance Monitoring IDs.
		application_performance_monitoring_ids?: [...string]

		// The arguments to the entrypoint. The docker image's `CMD` is used if not specified.
		arguments?: [...string]

		// The entrypoint array. It will not be executed within a shell. The docker
		// image's `ENTRYPOINT` is used if not specified.
		commands?: [...string]

		// The environment variables of the Spring Cloud Deployment as a map of key-value pairs.
		environment_variables?: [string]: string
		id?: string

		// Container image of the custom container. This should be in the form of
		// `<repository>:<tag>` without the server name of the registry.
		image!: string

		// The required instance count of the Spring Cloud Deployment.
		instance_count?: number

		// The language framework of the container image.
		language_framework?: string

		// The name which should be used for this Spring Cloud Container Deployment.
		name!: string

		// The name of the registry that contains the container image.
		server!: string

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
