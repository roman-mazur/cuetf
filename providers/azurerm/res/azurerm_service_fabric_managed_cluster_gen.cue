package res

import "list"

azurerm_service_fabric_managed_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_service_fabric_managed_cluster")
	close({
		authentication?:        matchN(1, [#authentication, list.MaxItems(1) & [...#authentication]])
		custom_fabric_setting?: matchN(1, [#custom_fabric_setting, [...#custom_fabric_setting]])
		lb_rule!:               matchN(1, [#lb_rule, list.MinItems(1) & [...#lb_rule]])
		node_type?:             matchN(1, [#node_type, [...#node_type]])
		timeouts?:              #timeouts

		// If true, backup service is enabled.
		backup_service_enabled?: bool

		// Port to use when connecting to the cluster.
		client_connection_port!: number

		// Hostname for the cluster. If unset the cluster's name will be used.
		dns_name?: string

		// If true, DNS service is enabled.
		dns_service_enabled?: bool

		// Port that should be used by the Service Fabric Explorer to visualize
		// applications and cluster status.
		http_gateway_port!: number
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Resource Group.
		name!: string

		// Administrator password for the VMs that will be created as part of this cluster.
		password?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// SKU for this cluster.
		sku?: string

		// The ID of the Subnet.
		subnet_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Upgrade wave for the fabric runtime.
		upgrade_wave?: string

		// Administrator password for the VMs that will be created as part of this cluster.
		username?: string
	})

	#authentication: close({
		active_directory?: matchN(1, [
			_#defs."/$defs/authentication/$defs/active_directory",
			list.MaxItems(1) & [..._#defs."/$defs/authentication/$defs/active_directory"],
		])
		certificate?: matchN(1, [
			_#defs."/$defs/authentication/$defs/certificate",
			[..._#defs."/$defs/authentication/$defs/certificate"],
		])
	})

	#custom_fabric_setting: close({
		// Parameter name.
		parameter!: string

		// Section name.
		section!: string

		// Parameter value.
		value!: string
	})

	#lb_rule: close({
		// LB Backend port.
		backend_port!: number

		// LB Frontend port.
		frontend_port!: number

		// Protocol for the probe.
		probe_protocol!: string

		// Path for the probe to check, when probe protocol is set to `http`.
		probe_request_path?: string

		// The transport protocol used in this rule.
		protocol!: string
	})

	#node_type: close({
		vm_secrets?: matchN(1, [
			_#defs."/$defs/node_type/$defs/vm_secrets",
			[..._#defs."/$defs/node_type/$defs/vm_secrets"],
		])

		// Sets the port range available for applications. Format is
		// `<from_port>-<to_port>`, for example `10000-20000`.
		application_port_range!: string

		// A list of key/value pairs used to set capacity tags for this node type.
		capacities?: [string]: string

		// The size of the data disk in gigabytes.
		data_disk_size_gb!: number

		// The type of the disk to use for storing data.
		data_disk_type?: string

		// Sets the port range available for the OS. Format is `<from_port>-<to_port>`,
		// for example `10000-20000`. There has to be at least 255 ports available and
		// cannot overlap with `application_port_range`.
		ephemeral_port_range!: string
		id?:                   string

		// If set the node type can be composed of multiple placement groups.
		multiple_placement_groups_enabled?: bool

		// The name which should be used for this node type.
		name!: string

		// A list of placement tags that can be used to indicate where services should run.
		placement_properties?: [string]: string

		// If set to true, system services will run on this node type. Only one node
		// type should be marked as primary. Primary node type cannot be deleted or
		// changed once they're created.
		primary?: bool

		// If set to true, only stateless workloads can run on this node type.
		stateless?: bool

		// The offer type of the marketplace image cluster VMs will use.
		vm_image_offer!: string

		// The publisher of the marketplace image cluster VMs will use.
		vm_image_publisher!: string

		// The SKU of the marketplace image cluster VMs will use.
		vm_image_sku!: string

		// The version of the marketplace image cluster VMs will use.
		vm_image_version!: string

		// The number of instances this node type will launch.
		vm_instance_count!: number

		// The size of the instances in this node type.
		vm_size!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/authentication/$defs/active_directory": close({
		// The ID of the Client Application.
		client_application_id!: string

		// The ID of the Cluster Application.
		cluster_application_id!: string

		// The ID of the Tenant.
		tenant_id!: string
	})

	_#defs: "/$defs/authentication/$defs/certificate": close({
		// The certificate's CN.
		common_name?: string

		// The thumbprint of the certificate.
		thumbprint!: string

		// The type of the certificate.
		type!: string
	})

	_#defs: "/$defs/node_type/$defs/vm_secrets": close({
		certificates!: matchN(1, [
			_#defs."/$defs/node_type/$defs/vm_secrets/$defs/certificates",
			list.MinItems(1) & [..._#defs."/$defs/node_type/$defs/vm_secrets/$defs/certificates"],
		])

		// The ID of the Vault that contains the certificates.
		vault_id!: string
	})

	_#defs: "/$defs/node_type/$defs/vm_secrets/$defs/certificates": close({
		// The certificate store on the Virtual Machine to which the certificate should be added.
		store!: string

		// The URL of a certificate that has been uploaded to Key Vault as a secret.
		url!: string
	})
}
