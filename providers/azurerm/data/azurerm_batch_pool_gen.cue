package data

azurerm_batch_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_batch_pool")
	close({
		timeouts?: #timeouts

		// The Batch Account name associated with the Batch pool.
		account_name!: string

		// An `auto_scale` block that describes the scale settings when using auto scale.
		auto_scale?: [...close({
			evaluation_interval?: string
			formula?:             string
		})]

		// The container configuration used in the pool's VMs.
		container_configuration?: [...close({
			container_image_names?: [...string]
			container_registries?: [...close({
				password?:                  string
				registry_server?:           string
				user_assigned_identity_id?: string
				user_name?:                 string
			})]
			type?: string
		})]

		// A `data_disks` block describes the data disk settings.
		data_disks?: [...close({
			caching?:              string
			disk_size_gb?:         number
			lun?:                  number
			storage_account_type?: string
		})]

		// A `disk_encryption` block describes the disk encryption configuration applied
		// on compute nodes in the pool.
		disk_encryption?: [...close({disk_encryption_target?: string})]
		display_name?:    string

		// An `extensions` block describes the extension settings.
		extensions?: [...close({
			auto_upgrade_minor_version?: bool
			name?:                       string
			protected_settings?:         string
			provision_after_extensions?: [...string]
			publisher?:                  string
			settings_json?:              string
			type?:                       string
			type_handler_version?:       string
		})]

		// A `fixed_scale` block that describes the scale settings when using fixed scale.
		fixed_scale?: [...close({
			resize_timeout?:            string
			target_dedicated_nodes?:    number
			target_low_priority_nodes?: number
		})]

		// Whether the pool permits direct communication between nodes. This imposes
		// restrictions on which nodes can be assigned to the pool. Enabling this value
		// can reduce the chance of the requested number of nodes to be allocated in
		// the pool.
		inter_node_communication?: string
		id?:                       string

		// The type of on-premises license to be used when deploying the operating system.
		license_type?: string

		// The maximum number of tasks that can run concurrently on a single compute node in the pool.
		max_tasks_per_node?: number

		// A `mount` block that describes mount configuration.
		mount?: [...close({
			azure_blob_file_system?: [...close({
				account_key?:         string
				account_name?:        string
				blobfuse_options?:    string
				container_name?:      string
				identity_id?:         string
				relative_mount_path?: string
				sas_key?:             string
			})]
			azure_file_share?: [...close({
				account_key?:         string
				account_name?:        string
				azure_file_url?:      string
				mount_options?:       string
				relative_mount_path?: string
			})]
			cifs_mount?: [...close({
				mount_options?:       string
				password?:            string
				relative_mount_path?: string
				source?:              string
				user_name?:           string
			})]
			nfs_mount?: [...close({
				mount_options?:       string
				relative_mount_path?: string
				source?:              string
			})]
		})]

		// The name of the Batch pool.
		name!: string
		metadata?: [string]: string

		// The SKU of the node agents in the Batch pool.
		node_agent_sku_id?: string

		// A `node_placement` block that describes the placement policy for allocating nodes in the pool.
		node_placement?: [...close({policy?: string})]

		// The ephemeral disk placement for operating system disk for all VMs in the pool.
		os_disk_placement?: string
		network_configuration?: [...close({
			accelerated_networking_enabled?: bool
			dynamic_vnet_assignment_scope?:  string
			endpoint_configuration?: [...close({
				backend_port?:        number
				frontend_port_range?: string
				name?:                string
				network_security_group_rules?: [...close({
					access?:                string
					priority?:              number
					source_address_prefix?: string
					source_port_ranges?:    [...string]
				})]
				protocol?: string
			})]
			public_address_provisioning_type?: string
			public_ips?:                       [...string]
			subnet_id?:                        string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A `start_task` block that describes the start task settings for the Batch pool.
		start_task?: [...close({
			command_line?: string
			common_environment_properties?: [string]: string
			container?: [...close({
				image_name?: string
				registry?: [...close({
					password?:                  string
					registry_server?:           string
					user_assigned_identity_id?: string
					user_name?:                 string
				})]
				run_options?:       string
				working_directory?: string
			})]
			resource_file?: [...close({
				auto_storage_container_name?: string
				blob_prefix?:                 string
				file_mode?:                   string
				file_path?:                   string
				http_url?:                    string
				storage_container_url?:       string
				user_assigned_identity_id?:   string
			})]
			task_retry_maximum?: number
			user_identity?: [...close({
				auto_user?: [...close({
					elevation_level?: string
					scope?:           string
				})]
				user_name?: string
			})]
			wait_for_success?: bool
		})]

		// The reference of the storage image used by the nodes in the Batch pool.
		storage_image_reference?: [...close({
			id?:        string
			offer?:     string
			publisher?: string
			sku?:       string
			version?:   string
		})]

		// A `task_scheduling_policy` block that describes how tasks are distributed
		// across compute nodes in a pool.
		task_scheduling_policy?: [...close({node_fill_type?: string})]

		// A `user_accounts` block that describes the list of user accounts to be
		// created on each node in the pool.
		user_accounts?: [...close({
			elevation_level?: string
			linux_user_configuration?: [...close({
				gid?:             number
				ssh_private_key?: string
				uid?:             number
			})]
			name?:                       string
			password?:                   string
			windows_user_configuration?: [...close({login_mode?: string})]
		})]

		// The size of the VM created in the Batch pool.
		vm_size?: string

		// A `windows` block that describes the Windows configuration in the pool.
		windows?: [...close({enable_automatic_updates?: bool})]
	})

	#timeouts: close({read?: string})
}
