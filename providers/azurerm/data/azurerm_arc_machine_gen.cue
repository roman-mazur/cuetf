package data

azurerm_arc_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_arc_machine")
	close({
		timeouts?: #timeouts

		// The AD fully qualified display name.
		active_directory_fqdn?: string
		agent?: [...close({
			extensions_allow_list?: [...close({
				publisher?: string
				type?:      string
			})]
			extensions_block_list?: [...close({
				publisher?: string
				type?:      string
			})]
			extensions_enabled?:          bool
			guest_configuration_enabled?: bool
			incoming_connections_ports?:  [...string]
			proxy_bypass?:                [...string]
			proxy_url?:                   string
		})]

		// The Azure Arc machine agent full version.
		agent_version?: string

		// Public Key that the client provides to be used during initial resource onboarding.
		client_public_key?: string

		// The Azure Arc machine display name.
		display_name?:   string
		cloud_metadata?: [...close({provider?: string})]

		// The DNS fully qualified display name.
		dns_fqdn?: string
		detected_properties?: [string]: string

		// The Windows domain name.
		domain_name?: string

		// The time of the last status change.
		last_status_change_time?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The Azure Arc machine fully qualified display name.
		machine_fqdn?: string
		id?:           string

		// Whether any MS SQL instance is discovered on the machine.
		mssql_discovered?: bool
		identity?: [...close({
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The name of this Azure Arc machine.
		name!: string

		// The Operating System running on the Azure Arc machine.
		os_name?: string

		// The Operating System product SKU.
		os_sku?: string
		location_data?: [...close({
			city?:              string
			country_or_region?: string
			district?:          string
			name?:              string
		})]

		// The type of Operating System.
		os_type?: string

		// The version of Operating System running on the Azure Arc machine.
		os_version?: string

		// The resource ID of the parent cluster (Azure HCI) this machine is assigned to, if any.
		parent_cluster_resource_id?: string

		// The resource ID of the parent cluster (Azure HCI) this machine is assigned to, if any.
		private_link_scope_resource_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		os_profile?: [...close({
			computer_name?: string
			linux?: [...close({
				patch?: [...close({
					assessment_mode?: string
					patch_mode?:      string
				})]
			})]
			windows?: [...close({
				patch?: [...close({
					assessment_mode?: string
					patch_mode?:      string
				})]
			})]
		})]

		// The status of the Azure Arc machine agent.
		status?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Azure Arc machine unique ID.
		vm_id?: string

		// The Arc Machine's unique SMBIOS ID.
		vm_uuid?: string
		service_status?: [...close({
			extension_service?: [...close({
				startup_type?: string
				status?:       string
			})]
			guest_configuration_service?: [...close({
				startup_type?: string
				status?:       string
			})]
		})]
	})

	#timeouts: close({read?: string})
}
