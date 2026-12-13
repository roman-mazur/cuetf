package data

azurerm_windows_web_app: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_windows_web_app")
	close({
		timeouts?: #timeouts

		// A map of key-value pairs of App Settings.
		app_settings?: [string]: string
		auth_settings?: [...close({
			active_directory?: [...close({
				allowed_audiences?:          [...string]
				client_id?:                  string
				client_secret?:              string
				client_secret_setting_name?: string
			})]
			additional_login_parameters?: [string]: string
			allowed_external_redirect_urls?: [...string]
			default_provider?:               string
			enabled?:                        bool
			facebook?: [...close({
				app_id?:                  string
				app_secret?:              string
				app_secret_setting_name?: string
				oauth_scopes?:            [...string]
			})]
			github?: [...close({
				client_id?:                  string
				client_secret?:              string
				client_secret_setting_name?: string
				oauth_scopes?:               [...string]
			})]
			google?: [...close({
				client_id?:                  string
				client_secret?:              string
				client_secret_setting_name?: string
				oauth_scopes?:               [...string]
			})]
			issuer?: string
			microsoft?: [...close({
				client_id?:                  string
				client_secret?:              string
				client_secret_setting_name?: string
				oauth_scopes?:               [...string]
			})]
			runtime_version?:               string
			token_refresh_extension_hours?: number
			token_store_enabled?:           bool
			twitter?: [...close({
				consumer_key?:                 string
				consumer_secret?:              string
				consumer_secret_setting_name?: string
			})]
			unauthenticated_client_action?: string
		})]

		// Whether Client Affinity is enabled.
		client_affinity_enabled?: bool
		auth_settings_v2?: [...close({
			active_directory_v2?: [...close({
				allowed_applications?:                 [...string]
				allowed_audiences?:                    [...string]
				allowed_groups?:                       [...string]
				allowed_identities?:                   [...string]
				client_id?:                            string
				client_secret_certificate_thumbprint?: string
				client_secret_setting_name?:           string
				jwt_allowed_client_applications?:      [...string]
				jwt_allowed_groups?:                   [...string]
				login_parameters?: [string]: string
				tenant_auth_endpoint?:        string
				www_authentication_disabled?: bool
			})]
			apple_v2?: [...close({
				client_id?:                  string
				client_secret_setting_name?: string
				login_scopes?:               [...string]
			})]
			auth_enabled?:            bool
			azure_static_web_app_v2?: [...close({client_id?: string})]
			config_file_path?:        string
			custom_oidc_v2?: [...close({
				authorisation_endpoint?:        string
				certification_uri?:             string
				client_credential_method?:      string
				client_id?:                     string
				client_secret_setting_name?:    string
				issuer_endpoint?:               string
				name?:                          string
				name_claim_type?:               string
				openid_configuration_endpoint?: string
				scopes?:                        [...string]
				token_endpoint?:                string
			})]
			default_provider?: string
			excluded_paths?:   [...string]
			facebook_v2?: [...close({
				app_id?:                  string
				app_secret_setting_name?: string
				graph_api_version?:       string
				login_scopes?:            [...string]
			})]
			forward_proxy_convention?:                string
			forward_proxy_custom_host_header_name?:   string
			forward_proxy_custom_scheme_header_name?: string
			github_v2?: [...close({
				client_id?:                  string
				client_secret_setting_name?: string
				login_scopes?:               [...string]
			})]
			google_v2?: [...close({
				allowed_audiences?:          [...string]
				client_id?:                  string
				client_secret_setting_name?: string
				login_scopes?:               [...string]
			})]
			http_route_api_prefix?: string
			login?: [...close({
				allowed_external_redirect_urls?:    [...string]
				cookie_expiration_convention?:      string
				cookie_expiration_time?:            string
				logout_endpoint?:                   string
				nonce_expiration_time?:             string
				preserve_url_fragments_for_logins?: bool
				token_refresh_extension_time?:      number
				token_store_enabled?:               bool
				token_store_path?:                  string
				token_store_sas_setting_name?:      string
				validate_nonce?:                    bool
			})]
			microsoft_v2?: [...close({
				allowed_audiences?:          [...string]
				client_id?:                  string
				client_secret_setting_name?: string
				login_scopes?:               [...string]
			})]
			require_authentication?: bool
			require_https?:          bool
			runtime_version?:        string
			twitter_v2?: [...close({
				consumer_key?:                 string
				consumer_secret_setting_name?: string
			})]
			unauthenticated_action?: string
		})]

		// Whether Client Certificates are enabled.
		client_certificate_enabled?: bool
		backup?: [...close({
			enabled?: bool
			name?:    string
			schedule?: [...close({
				frequency_interval?:       number
				frequency_unit?:           string
				keep_at_least_one_backup?: bool
				last_execution_time?:      string
				retention_period_days?:    number
				start_time?:               string
			})]
			storage_account_url?: string
		})]

		// Paths to exclude when using client certificates, separated by `;`.
		client_certificate_exclusion_paths?: string

		// The Client Certificate mode.
		client_certificate_mode?: string

		// The identifier used by App Service to perform domain ownership verification via DNS TXT record.
		custom_domain_verification_id?: string

		// Whether the Windows Web App is enabled.
		enabled?: bool

		// Whether the default FTP Basic Authentication publishing credentials are enabled.
		ftp_publish_basic_authentication_enabled?: bool
		connection_string?: [...close({
			name?:  string
			type?:  string
			value?: string
		})]

		// The ID of the App Service Environment used by App Service.
		hosting_environment_id?: string

		// Whether the Windows Web App requires HTTPS connections.
		https_only?:       bool
		default_hostname?: string

		// The string representation of the Windows Web App Kind.
		kind?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Windows Web App.
		name!: string

		// The list of Outbound IP Addresses for this Windows Web App.
		outbound_ip_address_list?: [...string]

		// A string representation of the list of Outbound IP Addresses for this Windows Web App.
		outbound_ip_addresses?: string
		id?:                    string

		// The list of Possible Outbound IP Addresses that could be used by this Windows Web App.
		possible_outbound_ip_address_list?: [...string]
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The string representation of the list of Possible Outbound IP Addresses that
		// could be used by this Windows Web App.
		possible_outbound_ip_addresses?: string

		// Whether Public Network Access is enabled for the Windows Web App.
		public_network_access_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		logs?: [...close({
			application_logs?: [...close({
				azure_blob_storage?: [...close({
					level?:             string
					retention_in_days?: number
					sas_url?:           string
				})]
				file_system_level?: string
			})]
			detailed_error_messages?: bool
			failed_request_tracing?:  bool
			http_logs?: [...close({
				azure_blob_storage?: [...close({
					retention_in_days?: number
					sas_url?:           string
				})]
				file_system?: [...close({
					retention_in_days?: number
					retention_in_mb?:   number
				})]
			})]
		})]

		// The ID of the Service Plan in which this Windows Web App resides.
		service_plan_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The subnet ID which the Windows Web App is VNet Integrated with.
		virtual_network_subnet_id?: string

		// Whether the default WebDeploy Basic Authentication publishing credentials are enabled.
		webdeploy_publish_basic_authentication_enabled?: bool
		site_config?: [...close({
			always_on?:             bool
			api_definition_url?:    string
			api_management_api_id?: string
			app_command_line?:      string
			application_stack?: [...close({
				current_stack?:                string
				docker_image_name?:            string
				docker_registry_password?:     string
				docker_registry_url?:          string
				docker_registry_username?:     string
				dotnet_core_version?:          string
				dotnet_version?:               string
				java_container?:               string
				java_container_version?:       string
				java_embedded_server_enabled?: bool
				java_version?:                 string
				node_version?:                 string
				php_version?:                  string
				python?:                       bool
				python_version?:               string
				tomcat_version?:               string
			})]
			auto_heal_setting?: [...close({
				action?: [...close({
					action_type?: string
					custom_action?: [...close({
						executable?: string
						parameters?: string
					})]
					minimum_process_execution_time?: string
				})]
				trigger?: [...close({
					private_memory_kb?: number
					requests?: [...close({
						count?:    number
						interval?: string
					})]
					slow_request?: [...close({
						count?:      number
						interval?:   string
						time_taken?: string
					})]
					slow_request_with_path?: [...close({
						count?:      number
						interval?:   string
						path?:       string
						time_taken?: string
					})]
					status_code?: [...close({
						count?:             number
						interval?:          string
						path?:              string
						status_code_range?: string
						sub_status?:        number
						win32_status_code?: number
					})]
				})]
			})]
			container_registry_managed_identity_client_id?: string
			container_registry_use_managed_identity?:       bool
			cors?: [...close({
				allowed_origins?:     [...string]
				support_credentials?: bool
			})]
			default_documents?:              [...string]
			detailed_error_logging_enabled?: bool
			ftps_state?:                     string
			handler_mapping?: [...close({
				arguments?:             string
				extension?:             string
				script_processor_path?: string
			})]
			health_check_eviction_time_in_min?: number
			health_check_path?:                 string
			http2_enabled?:                     bool
			ip_restriction?: [...close({
				action?:      string
				description?: string
				headers?: [...close({
					x_azure_fdid?:      [...string]
					x_fd_health_probe?: [...string]
					x_forwarded_for?:   [...string]
					x_forwarded_host?:  [...string]
				})]
				ip_address?:                string
				name?:                      string
				priority?:                  number
				service_tag?:               string
				virtual_network_subnet_id?: string
			})]
			ip_restriction_default_action?: string
			load_balancing_mode?:           string
			local_mysql_enabled?:           bool
			managed_pipeline_mode?:         string
			minimum_tls_cipher_suite?:      string
			minimum_tls_version?:           string
			remote_debugging_enabled?:      bool
			remote_debugging_version?:      string
			scm_ip_restriction?: [...close({
				action?:      string
				description?: string
				headers?: [...close({
					x_azure_fdid?:      [...string]
					x_fd_health_probe?: [...string]
					x_forwarded_for?:   [...string]
					x_forwarded_host?:  [...string]
				})]
				ip_address?:                string
				name?:                      string
				priority?:                  number
				service_tag?:               string
				virtual_network_subnet_id?: string
			})]
			scm_ip_restriction_default_action?: string
			scm_minimum_tls_version?:           string
			scm_type?:                          string
			scm_use_main_ip_restriction?:       bool
			use_32_bit_worker?:                 bool
			virtual_application?: [...close({
				physical_path?: string
				preload?:       bool
				virtual_directory?: [...close({
					physical_path?: string
					virtual_path?:  string
				})]
				virtual_path?: string
			})]
			vnet_route_all_enabled?: bool
			websockets_enabled?:     bool
			windows_fx_version?:     string
			worker_count?:           number
		})]
		site_credential?: [...close({
			name?:     string
			password?: string
		})]
		sticky_settings?: [...close({
			app_setting_names?:       [...string]
			connection_string_names?: [...string]
		})]
		storage_account?: [...close({
			access_key?:   string
			account_name?: string
			mount_path?:   string
			name?:         string
			share_name?:   string
			type?:         string
		})]
		virtual_network_backup_restore_enabled?: bool
	})

	#timeouts: close({read?: string})
}
