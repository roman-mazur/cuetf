package data

azurerm_container_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_app")
	close({
		timeouts?: #timeouts

		// The ID of the Container App Environment this Container App is linked to.
		container_app_environment_id?: string

		// The ID of the Custom Domain Verification for this Container App.
		custom_domain_verification_id?: string
		dapr?: [...close({
			app_id?:       string
			app_port?:     number
			app_protocol?: string
		})]

		// The fully qualified domain name of the latest Container App.
		latest_revision_fqdn?: string
		id?:                   string

		// The name of the latest Container Revision.
		latest_revision_name?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		ingress?: [...close({
			allow_insecure_connections?: bool
			client_certificate_mode?:    string
			cors?: [...close({
				allow_credentials_enabled?: bool
				allowed_headers?:           [...string]
				allowed_methods?:           [...string]
				allowed_origins?:           [...string]
				exposed_headers?:           [...string]
				max_age_in_seconds?:        number
			})]
			custom_domain?: [...close({
				certificate_binding_type?: string
				certificate_id?:           string
				name?:                     string
			})]
			exposed_port?:     number
			external_enabled?: bool
			fqdn?:             string
			ip_security_restriction?: [...close({
				action?:           string
				description?:      string
				ip_address_range?: string
				name?:             string
			})]
			session_affinity_enabled?: bool
			target_port?:              number
			traffic_weight?: [...close({
				label?:           string
				latest_revision?: bool
				percentage?:      number
				revision_suffix?: string
			})]
			transport?: string
		})]

		// The max inactive revisions for this Container App.
		max_inactive_revisions?: number

		// The name of the Container App.
		name!: string

		// Whether the data source should read the secrets from the Container App.
		read_secrets?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The revision mode of the Container App.
		revision_mode?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		outbound_ip_addresses?: [...string]

		// The name of the Workload Profile in the Container App Environment in which
		// this Container App is running.
		workload_profile_name?: string
		registry?: [...close({
			identity?:             string
			password_secret_name?: string
			server?:               string
			username?:             string
		})]
		secret?: [...close({
			identity?:            string
			key_vault_secret_id?: string
			name?:                string
			value?:               string
		})]
		template?: [...close({
			azure_queue_scale_rule?: [...close({
				authentication?: [...close({
					secret_name?:       string
					trigger_parameter?: string
				})]
				name?:         string
				queue_length?: number
				queue_name?:   string
			})]
			container?: [...close({
				args?:    [...string]
				command?: [...string]
				cpu?:     number
				env?: [...close({
					name?:        string
					secret_name?: string
					value?:       string
				})]
				ephemeral_storage?: string
				image?:             string
				liveness_probe?: [...close({
					failure_count_threshold?: number
					header?: [...close({
						name?:  string
						value?: string
					})]
					host?:             string
					initial_delay?:    number
					interval_seconds?: number
					path?:             string
					port?:             number
					timeout?:          number
					transport?:        string
				})]
				memory?: string
				name?:   string
				readiness_probe?: [...close({
					failure_count_threshold?: number
					header?: [...close({
						name?:  string
						value?: string
					})]
					host?:                    string
					initial_delay?:           number
					interval_seconds?:        number
					path?:                    string
					port?:                    number
					success_count_threshold?: number
					timeout?:                 number
					transport?:               string
				})]
				startup_probe?: [...close({
					failure_count_threshold?: number
					header?: [...close({
						name?:  string
						value?: string
					})]
					host?:             string
					initial_delay?:    number
					interval_seconds?: number
					path?:             string
					port?:             number
					timeout?:          number
					transport?:        string
				})]
				volume_mounts?: [...close({
					name?:     string
					path?:     string
					sub_path?: string
				})]
			})]
			cooldown_period_in_seconds?: number
			custom_scale_rule?: [...close({
				authentication?: [...close({
					secret_name?:       string
					trigger_parameter?: string
				})]
				custom_rule_type?: string
				identity_id?:      string
				metadata?: [string]: string
				name?: string
			})]
			http_scale_rule?: [...close({
				authentication?: [...close({
					secret_name?:       string
					trigger_parameter?: string
				})]
				concurrent_requests?: string
				name?:                string
			})]
			init_container?: [...close({
				args?:    [...string]
				command?: [...string]
				cpu?:     number
				env?: [...close({
					name?:        string
					secret_name?: string
					value?:       string
				})]
				ephemeral_storage?: string
				image?:             string
				memory?:            string
				name?:              string
				volume_mounts?: [...close({
					name?:     string
					path?:     string
					sub_path?: string
				})]
			})]
			max_replicas?:                number
			min_replicas?:                number
			polling_interval_in_seconds?: number
			revision_suffix?:             string
			tcp_scale_rule?: [...close({
				authentication?: [...close({
					secret_name?:       string
					trigger_parameter?: string
				})]
				concurrent_requests?: string
				name?:                string
			})]
			termination_grace_period_seconds?: number
			volume?: [...close({
				mount_options?: string
				name?:          string
				storage_name?:  string
				storage_type?:  string
			})]
		})]
	})

	#timeouts: close({read?: string})
}
