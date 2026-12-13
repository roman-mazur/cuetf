package res

import "list"

azurerm_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_private_endpoint")
	close({
		ip_configuration?:       matchN(1, [#ip_configuration, [...#ip_configuration]])
		private_dns_zone_group?: matchN(1, [#private_dns_zone_group, list.MaxItems(1) & [...#private_dns_zone_group]])
		private_service_connection!: matchN(1, [
			#private_service_connection,
			list.MaxItems(1) & list.MinItems(1) & [...#private_service_connection],
		])
		timeouts?: #timeouts
		custom_dns_configs?: [...close({
			fqdn?:         string
			ip_addresses?: [...string]
		})]

		// The custom name of the network interface attached to the Private Endpoint.
		custom_network_interface_name?: string

		// The Edge Zone within the Azure Region to deploy to.
		edge_zone?: string

		// The IP version type for the Private Endpoint.
		ip_version_type?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Name of the Private Endpoint.
		name!: string

		// The ID of the Subnet from which Private IP Addresses will be allocated for this Private Endpoint.
		subnet_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		network_interface?: [...close({
			id?:   string
			name?: string
		})]
		private_dns_zone_configs?: [...close({
			id?:                  string
			name?:                string
			private_dns_zone_id?: string
			record_sets?: [...close({
				fqdn?:         string
				ip_addresses?: [...string]
				name?:         string
				ttl?:          number
				type?:         string
			})]
		})]
		resource_group_name!: string
	})

	#ip_configuration: close({
		// The member name this IP address applies to. If it is not specified, it will
		// use the value of `subresource_name`.
		member_name?: string

		// The Name of the IP Configuration.
		name!: string

		// The static IP address within the Private Endpoint's subnet to be used.
		private_ip_address!: string

		// The subresource this IP address applies to. `subresource_names` corresponds to `group_id`.
		subresource_name?: string
	})

	#private_dns_zone_group: close({
		// The ID of the Private DNS Zone Group.
		id?: string

		// The Name of the Private DNS Zone Group.
		name!: string

		// The list of Private DNS Zones to include within the `private_dns_zone_group`.
		private_dns_zone_ids!: [...string]
	})

	#private_service_connection: close({
		// Whether changes on the service provider require any updates on the consumer.
		action_required?: string

		// The reason for approval/rejection of the connection.
		description?: string

		// Whether the Private Endpoint requires manual approval from the remote resource owner.
		is_manual_connection!: bool

		// The Name of the Private Service Connection.
		name!: string

		// The Service Alias of the Private Link Enabled Remote Resource which this
		// Private Endpoint should be connected to.
		private_connection_resource_alias?: string

		// The ID of the Private Link Enabled Remote Resource which this Private
		// Endpoint should be connected to. For a Web App or Function App slot, the
		// parent Web App should be used in this field instead of a reference to the
		// slot itself.
		private_connection_resource_id?: string

		// The private IP address associated with the Private Endpoint, you will have a
		// private IP address assigned to the Private Endpoint even if the connection
		// request was `Rejected`.
		private_ip_address?: string

		// A message passed to the owner of the remote resource when the Private
		// Endpoint attempts to establish the connection to the remote resource. The
		// provider allows a maximum request message length of `140` characters,
		// however the request message maximum length is dependent on the service the
		// Private Endpoint is connected to. Only valid if `is_manual_connection` is
		// set to `true`.
		request_message?: string

		// The status of the connection between the service consumer and provider.
		status?: string

		// A list of subresource names which the Private Endpoint can connect to.
		// `subresource_names` corresponds to `group_id`.
		subresource_names?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
