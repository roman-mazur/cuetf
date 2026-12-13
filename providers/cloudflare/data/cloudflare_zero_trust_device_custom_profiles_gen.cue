package data

cloudflare_zero_trust_device_custom_profiles: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_zero_trust_device_custom_profiles")
	close({
		account_id?: string

		// Max items to fetch, default: 1000
		max_items?: number

		// Filter profiles by client type. When omitted, only WARP profiles are returned.
		// Available values: "warp", "browser_extension".
		profile_type?: string

		// The items returned by the data source
		result?: matchN(1, [close({
			// Whether to allow the user to switch WARP between modes.
			allow_mode_switch?: bool

			// Browser extension proxy settings. Required when profile_type is
			// browser_extension and invalid for WARP profiles.
			browser_extension_config?: close({
				// Whether the user may disable the browser extension proxy.
				// Available values: "unlocked", "locked".
				proxy_control?: string

				// Whether the browser extension proxy is active.
				proxy_enabled?: bool
			})

			// Whether to receive update notifications when a new version of the client is available.
			allow_updates?: bool

			// List of DNS search suffixes to apply to clients. Suffixes are evaluated in
			// order. Use an empty array to clear.
			dns_search_suffixes?: matchN(1, [close({
				// A description of the DNS search suffix.
				description?: string

				// The DNS search suffix to append when resolving short hostnames.
				suffix?: string
			}), [...close({
				// A description of the DNS search suffix.
				description?: string

				// The DNS search suffix to append when resolving short hostnames.
				suffix?: string
			})]])

			// Whether to allow devices to leave the organization.
			allowed_to_leave?: bool

			// List of routes excluded in the WARP client's tunnel.
			exclude?: matchN(1, [close({
				// The address in CIDR format to exclude from the tunnel. If `address` is
				// present, `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to exclude from the tunnel. If `host` is present, `address` must not be present.
				host?: string
			}), [...close({
				// The address in CIDR format to exclude from the tunnel. If `address` is
				// present, `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to exclude from the tunnel. If `host` is present, `address` must not be present.
				host?: string
			})]])

			// The amount of time in seconds to reconnect after having been disabled.
			auto_connect?: number
			fallback_domains?: matchN(1, [close({
				// A description of the fallback domain, displayed in the client UI.
				description?: string

				// A list of IP addresses to handle domain resolution.
				dns_server?: [...string]

				// The domain suffix to match when resolving locally.
				suffix?: string
			}), [...close({
				// A description of the fallback domain, displayed in the client UI.
				description?: string

				// A list of IP addresses to handle domain resolution.
				dns_server?: [...string]

				// The domain suffix to match when resolving locally.
				suffix?: string
			})]])

			// Turn on the captive portal after the specified amount of time.
			captive_portal?: number

			// List of routes included in the WARP client's tunnel.
			include?: matchN(1, [close({
				// The address in CIDR format to include in the tunnel. If `address` is present,
				// `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to include in the tunnel. If `host` is present, `address` must not be present.
				host?: string
			}), [...close({
				// The address in CIDR format to include in the tunnel. If `address` is present,
				// `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to include in the tunnel. If `host` is present, `address` must not be present.
				host?: string
			})]])

			// Whether the policy is the account default. WARP group profiles cannot set this field.
			default?: bool
			service_mode_v2?: close({
				// The mode to run the WARP client under.
				mode?: string

				// The port number when used with proxy mode.
				port?: number
			})

			// A description of the profile.
			description?: string

			// Virtual network access settings for the device.
			virtual_networks?: close({
				// List of virtual network IDs the device is allowed to access. When
				// virtual_networks is set, at least one entry is required.
				allowed?: [...string]

				// The default virtual network ID. Must be included in the `allowed` list.
				default?: string
			})

			// If the `dns_server` field of a fallback domain is not present, the client
			// will fall back to a best guess of the default/system DNS resolvers unless
			// this policy option is set to `true`.
			disable_auto_fallback?: bool

			// Determines whether the WARP client can silently reauthenticate the user with
			// device credentials (Microsoft Entra) instead of prompting for browser-based
			// reauthentication.
			enable_device_credential_authentication?: bool

			// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel
			// interface. (Windows only). NetBT is disabled by default for security
			// reasons.
			enable_netbt?: bool

			// Whether the policy will be applied to matching devices.
			enabled?: bool

			// Whether to add Microsoft IPs to Split Tunnel exclusions.
			exclude_office_ips?: bool
			gateway_unique_id?:  string
			id?:                 string

			// The amount of time in minutes a user is allowed access to their LAN. A value
			// of 0 will allow LAN access until the next WARP reconnection, such as a
			// reboot or a laptop waking from sleep. Note that this field is omitted from
			// the response if null or unset.
			lan_allow_minutes?: number

			// The size of the subnet for the local access network. Note that this field is
			// omitted from the response if null or unset.
			lan_allow_subnet_size?: number

			// The wirefilter expression to match devices. Available values:
			// "identity.email", "identity.groups.id", "identity.groups.name",
			// "identity.groups.email", "identity.service_token_uuid",
			// "identity.saml_attributes", "network", "os.name", "os.version",
			// "device.tags".
			match?: string

			// The name of the device settings profile.
			name?:      string
			policy_id?: string

			// The precedence of the policy. Lower values indicate higher precedence.
			// Policies will be evaluated in ascending order of this field.
			precedence?: number

			// The client type to which the device settings profile applies. This field is
			// set when the profile is created, cannot be changed, and is ignored on
			// updates.
			// Available values: "warp", "browser_extension".
			profile_type?: string

			// Determines if the operating system will register WARP's local interface IP
			// with your on-premises DNS server.
			register_interface_ip_with_dns?: bool

			// Determines whether the WARP client indicates to SCCM that it is inside a VPN
			// boundary. (Windows only).
			sccm_vpn_boundary_support?: bool

			// The URL to launch when the Send Feedback button is clicked.
			support_url?: string

			// Whether to allow the user to turn off the WARP switch and disconnect the client.
			switch_locked?: bool

			// Determines which tunnel protocol to use.
			tunnel_protocol?: string

			// Determines whether uninstalling the WARP client requires an override code. (Windows only).
			uninstall_protection?: bool
		}), [...close({
			// Whether to allow the user to switch WARP between modes.
			allow_mode_switch?: bool

			// Browser extension proxy settings. Required when profile_type is
			// browser_extension and invalid for WARP profiles.
			browser_extension_config?: close({
				// Whether the user may disable the browser extension proxy.
				// Available values: "unlocked", "locked".
				proxy_control?: string

				// Whether the browser extension proxy is active.
				proxy_enabled?: bool
			})

			// Whether to receive update notifications when a new version of the client is available.
			allow_updates?: bool

			// List of DNS search suffixes to apply to clients. Suffixes are evaluated in
			// order. Use an empty array to clear.
			dns_search_suffixes?: matchN(1, [close({
				// A description of the DNS search suffix.
				description?: string

				// The DNS search suffix to append when resolving short hostnames.
				suffix?: string
			}), [...close({
				// A description of the DNS search suffix.
				description?: string

				// The DNS search suffix to append when resolving short hostnames.
				suffix?: string
			})]])

			// Whether to allow devices to leave the organization.
			allowed_to_leave?: bool

			// List of routes excluded in the WARP client's tunnel.
			exclude?: matchN(1, [close({
				// The address in CIDR format to exclude from the tunnel. If `address` is
				// present, `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to exclude from the tunnel. If `host` is present, `address` must not be present.
				host?: string
			}), [...close({
				// The address in CIDR format to exclude from the tunnel. If `address` is
				// present, `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to exclude from the tunnel. If `host` is present, `address` must not be present.
				host?: string
			})]])

			// The amount of time in seconds to reconnect after having been disabled.
			auto_connect?: number
			fallback_domains?: matchN(1, [close({
				// A description of the fallback domain, displayed in the client UI.
				description?: string

				// A list of IP addresses to handle domain resolution.
				dns_server?: [...string]

				// The domain suffix to match when resolving locally.
				suffix?: string
			}), [...close({
				// A description of the fallback domain, displayed in the client UI.
				description?: string

				// A list of IP addresses to handle domain resolution.
				dns_server?: [...string]

				// The domain suffix to match when resolving locally.
				suffix?: string
			})]])

			// Turn on the captive portal after the specified amount of time.
			captive_portal?: number

			// List of routes included in the WARP client's tunnel.
			include?: matchN(1, [close({
				// The address in CIDR format to include in the tunnel. If `address` is present,
				// `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to include in the tunnel. If `host` is present, `address` must not be present.
				host?: string
			}), [...close({
				// The address in CIDR format to include in the tunnel. If `address` is present,
				// `host` must not be present.
				address?: string

				// A description of the Split Tunnel item, displayed in the client UI.
				description?: string

				// The domain name to include in the tunnel. If `host` is present, `address` must not be present.
				host?: string
			})]])

			// Whether the policy is the account default. WARP group profiles cannot set this field.
			default?: bool
			service_mode_v2?: close({
				// The mode to run the WARP client under.
				mode?: string

				// The port number when used with proxy mode.
				port?: number
			})

			// A description of the profile.
			description?: string

			// Virtual network access settings for the device.
			virtual_networks?: close({
				// List of virtual network IDs the device is allowed to access. When
				// virtual_networks is set, at least one entry is required.
				allowed?: [...string]

				// The default virtual network ID. Must be included in the `allowed` list.
				default?: string
			})

			// If the `dns_server` field of a fallback domain is not present, the client
			// will fall back to a best guess of the default/system DNS resolvers unless
			// this policy option is set to `true`.
			disable_auto_fallback?: bool

			// Determines whether the WARP client can silently reauthenticate the user with
			// device credentials (Microsoft Entra) instead of prompting for browser-based
			// reauthentication.
			enable_device_credential_authentication?: bool

			// Determines whether NetBIOS over TCP/IP (NetBT) is enabled on the WARP tunnel
			// interface. (Windows only). NetBT is disabled by default for security
			// reasons.
			enable_netbt?: bool

			// Whether the policy will be applied to matching devices.
			enabled?: bool

			// Whether to add Microsoft IPs to Split Tunnel exclusions.
			exclude_office_ips?: bool
			gateway_unique_id?:  string
			id?:                 string

			// The amount of time in minutes a user is allowed access to their LAN. A value
			// of 0 will allow LAN access until the next WARP reconnection, such as a
			// reboot or a laptop waking from sleep. Note that this field is omitted from
			// the response if null or unset.
			lan_allow_minutes?: number

			// The size of the subnet for the local access network. Note that this field is
			// omitted from the response if null or unset.
			lan_allow_subnet_size?: number

			// The wirefilter expression to match devices. Available values:
			// "identity.email", "identity.groups.id", "identity.groups.name",
			// "identity.groups.email", "identity.service_token_uuid",
			// "identity.saml_attributes", "network", "os.name", "os.version",
			// "device.tags".
			match?: string

			// The name of the device settings profile.
			name?:      string
			policy_id?: string

			// The precedence of the policy. Lower values indicate higher precedence.
			// Policies will be evaluated in ascending order of this field.
			precedence?: number

			// The client type to which the device settings profile applies. This field is
			// set when the profile is created, cannot be changed, and is ignored on
			// updates.
			// Available values: "warp", "browser_extension".
			profile_type?: string

			// Determines if the operating system will register WARP's local interface IP
			// with your on-premises DNS server.
			register_interface_ip_with_dns?: bool

			// Determines whether the WARP client indicates to SCCM that it is inside a VPN
			// boundary. (Windows only).
			sccm_vpn_boundary_support?: bool

			// The URL to launch when the Send Feedback button is clicked.
			support_url?: string

			// Whether to allow the user to turn off the WARP switch and disconnect the client.
			switch_locked?: bool

			// Determines which tunnel protocol to use.
			tunnel_protocol?: string

			// Determines whether uninstalling the WARP client requires an override code. (Windows only).
			uninstall_protection?: bool
		})]])
	})
}
