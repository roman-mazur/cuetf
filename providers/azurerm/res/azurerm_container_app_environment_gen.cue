package res

import "list"

azurerm_container_app_environment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_environment")
	close({
		identity?:         matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:         #timeouts
		workload_profile?: matchN(1, [#workload_profile, [...#workload_profile]])

		// The ID of the Custom Domain Verification for this Container App Environment.
		custom_domain_verification_id?: string

		// Application Insights connection string used by Dapr to export Service to
		// Service communication telemetry.
		dapr_application_insights_connection_string?: string

		// The default publicly resolvable name of this Container App Environment.
		default_domain?: string

		// The network addressing in which the Container Apps in this Container App
		// Environment will reside in CIDR notation.
		docker_bridge_cidr?: string
		id?:                 string

		// Name of the platform-managed Resource Group created for the Managed
		// Environment to host infrastructure resources.
		infrastructure_resource_group_name?: string

		// The existing Subnet to use for the Container Apps Control Plane.
		infrastructure_subnet_id?: string

		// Whether the Container Environment should operate in Internal Load Balancing Mode.
		internal_load_balancer_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID for the Log Analytics Workspace to link this Container Apps Managed Environment to.
		log_analytics_workspace_id?: string

		// Where the application logs will be saved for this Container Apps Managed
		// Environment. Omitting this value will result in logs being streamed only.
		logs_destination?: string

		// Whether mutual transport layer security (mTLS) should be enabled.
		mutual_tls_enabled?: bool

		// The name of the Container Apps Managed Environment.
		name!: string

		// The IP range, in CIDR notation, that is reserved for environment infrastructure IP addresses.
		platform_reserved_cidr?: string

		// The IP address from the IP range defined by `platform_reserved_cidr` that is
		// reserved for the internal DNS server.
		platform_reserved_dns_ip_address?: string

		// The public network access setting for the Container App Environment.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Static IP address of the Environment.
		static_ip_address?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether the Container App Environment should be created with Zone Redundancy enabled.
		zone_redundancy_enabled?: bool
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#workload_profile: close({
		// The maximum number of instances of workload profile that can be deployed in
		// the Container App Environment.
		maximum_count?: number

		// The minimum number of instances of workload profile that can be deployed in
		// the Container App Environment.
		minimum_count?: number

		// The name of the workload profile.
		name!: string

		// Workload profile type for the workloads to run on.
		workload_profile_type!: string
	})
}
