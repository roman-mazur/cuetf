package res

import "list"

azurerm_application_gateway: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_gateway")
	close({
		autoscale_configuration?: matchN(1, [#autoscale_configuration, list.MaxItems(1) & [...#autoscale_configuration]])
		backend?:                    matchN(1, [#backend, [...#backend]])
		backend_address_pool!:       matchN(1, [#backend_address_pool, list.MinItems(1) & [...#backend_address_pool]])
		backend_http_settings?:      matchN(1, [#backend_http_settings, [...#backend_http_settings]])
		custom_error_configuration?: matchN(1, [#custom_error_configuration, [...#custom_error_configuration]])
		frontend_ip_configuration!: matchN(1, [
			#frontend_ip_configuration,
			list.MinItems(1) & [...#frontend_ip_configuration],
		])
		frontend_port!: matchN(1, [#frontend_port, list.MinItems(1) & [...#frontend_port]])
		gateway_ip_configuration!: matchN(1, [
			#gateway_ip_configuration,
			list.MaxItems(2) & list.MinItems(1) & [...#gateway_ip_configuration],
		])
		global?:                     matchN(1, [#global, list.MaxItems(1) & [...#global]])
		http_listener?:              matchN(1, [#http_listener, [...#http_listener]])
		identity?:                   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		listener?:                   matchN(1, [#listener, [...#listener]])
		private_link_configuration?: matchN(1, [#private_link_configuration, [...#private_link_configuration]])
		probe?:                      matchN(1, [#probe, [...#probe]])
		redirect_configuration?:     matchN(1, [#redirect_configuration, [...#redirect_configuration]])
		request_routing_rule?:       matchN(1, [#request_routing_rule, [...#request_routing_rule]])
		rewrite_rule_set?:           matchN(1, [#rewrite_rule_set, [...#rewrite_rule_set]])
		routing_rule?:               matchN(1, [#routing_rule, [...#routing_rule]])
		sku!:                        matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		ssl_certificate?:            matchN(1, [#ssl_certificate, [...#ssl_certificate]])
		ssl_policy?:                 matchN(1, [#ssl_policy, list.MaxItems(1) & [...#ssl_policy]])
		ssl_profile?:                matchN(1, [#ssl_profile, [...#ssl_profile]])
		timeouts?:                   #timeouts
		trusted_client_certificate?: matchN(1, [#trusted_client_certificate, [...#trusted_client_certificate]])
		trusted_root_certificate?:   matchN(1, [#trusted_root_certificate, [...#trusted_root_certificate]])
		url_path_map?:               matchN(1, [#url_path_map, [...#url_path_map]])
		waf_configuration?:          matchN(1, [#waf_configuration, list.MaxItems(1) & [...#waf_configuration]])

		// Whether FIPS is enabled on the Application Gateway.
		fips_enabled?: bool

		// The ID of the Web Application Firewall Policy.
		firewall_policy_id?: string

		// Whether the Firewall Policy is associated with the Application Gateway.
		force_firewall_policy_association?: bool

		// Whether HTTP2 is enabled on the Application Gateway resource.
		http2_enabled?: bool
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Application Gateway.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		private_endpoint_connection?: [...close({
			id?:   string
			name?: string
		})]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#autoscale_configuration: close({
		// Maximum capacity for autoscaling.
		max_capacity?: number

		// Minimum capacity for autoscaling.
		min_capacity!: number
	})

	#backend: close({
		// Whether client IP preservation is enabled for this Backend Settings Collection.
		client_ip_preservation_enabled?: bool

		// Host header to be sent to the backend servers. Can only be set when `protocol` is `Tls`.
		host_name?: string

		// The ID of the Backend Settings Configuration.
		id?: string

		// The name of the Backend Settings Collection.
		name!: string

		// The port which should be used for this Backend Settings Collection.
		port!: number

		// The ID of the associated Probe.
		probe_id?: string

		// The name of an associated Probe.
		probe_name?: string

		// The Protocol which should be used.
		protocol!: string

		// The connection timeout in seconds.
		timeout_in_seconds?: number

		// A list of `trusted_root_certificate` names.
		trusted_root_certificate_names?: [...string]
	})

	#backend_address_pool: close({
		// A list of FQDNs which should be part of the Backend Address Pool.
		fqdns?: [...string]

		// The ID of the Backend Address Pool.
		id?: string

		// A list of IP Addresses which should be part of the Backend Address Pool.
		ip_addresses?: [...string]

		// The name of the Backend Address Pool.
		name!: string
	})

	#backend_http_settings: close({
		connection_draining?: matchN(1, [
			_#defs."/$defs/backend_http_settings/$defs/connection_draining",
			list.MaxItems(1) & [..._#defs."/$defs/backend_http_settings/$defs/connection_draining"],
		])

		// The name of the affinity cookie.
		affinity_cookie_name?: string

		// Whether to validate the certificate chain and expiry on the backend HTTPS servers.
		certificate_chain_validation_enabled?: bool

		// Whether Cookie-Based Affinity is enabled.
		cookie_based_affinity!: string

		// Whether to use a dedicated backend connection.
		dedicated_backend_connection_enabled?: bool

		// Host header to be sent to the backend servers. Cannot be set if
		// `pick_host_name_from_backend_address` is set to `true`.
		host_name?: string

		// The ID of the Backend HTTP Settings Configuration.
		id?: string

		// The name of the Backend HTTP Settings Collection.
		name!: string

		// The Path which should be used as a prefix for all HTTP requests.
		path?: string

		// Whether host header should be picked from the host name of the backend server.
		pick_host_name_from_backend_address?: bool

		// The port which should be used for this Backend HTTP Settings Collection.
		port!: number

		// The ID of the associated Probe.
		probe_id?: string

		// The name of an associated HTTP Probe.
		probe_name?: string

		// The Protocol which should be used.
		protocol!: string

		// The request timeout in seconds, which must be between 1 and 86400 seconds.
		request_timeout?: number

		// The Server Name Indication (SNI) hostname to send to the backend servers.
		sni_name?: string

		// Whether to enable Server Name Indication (SNI) validation on the backend HTTPS servers.
		sni_validation_enabled?: bool

		// A list of `trusted_root_certificate` names.
		trusted_root_certificate_names?: [...string]
	})

	#custom_error_configuration: close({
		// Error page URL of the Application Gateway custom error.
		custom_error_page_url!: string

		// The ID of the Custom Error Configuration.
		id?: string

		// Status code of the Application Gateway custom error.
		status_code!: string
	})

	#frontend_ip_configuration: close({
		// The ID of the Frontend IP Configuration.
		id?: string

		// The name of the Frontend IP Configuration.
		name!: string

		// The Private IP Address to use for the Application Gateway.
		private_ip_address?: string

		// The Allocation Method for the Private IP Address.
		private_ip_address_allocation?: string

		// The ID of the associated Private Link configuration.
		private_link_configuration_id?: string

		// The name of the Private Link configuration to use for this frontend IP configuration.
		private_link_configuration_name?: string

		// The ID of a Public IP Address which the Application Gateway should use. The
		// allocation method for the Public IP Address depends on the `sku` of this
		// Application Gateway. Refer to the [Azure documentation for public IP
		// addresses](https://learn.microsoft.com/azure/virtual-network/public-ip-addresses#application-gateways)
		// for details.
		public_ip_address_id?: string

		// The ID of the Subnet.
		subnet_id?: string
	})

	#frontend_port: close({
		// The ID of the Frontend Port.
		id?: string

		// The name of the Frontend Port.
		name!: string

		// The port used for this Frontend Port.
		port!: number
	})

	#gateway_ip_configuration: close({
		// The ID of the Gateway IP Configuration.
		id?: string

		// The Name of this Gateway IP Configuration.
		name!: string

		// The ID of the Subnet which the Application Gateway should be connected to.
		subnet_id!: string
	})

	#global: close({
		// Whether Application Gateway's Request buffer is enabled.
		request_buffering_enabled!: bool

		// Whether Application Gateway's Response buffer is enabled.
		response_buffering_enabled!: bool
	})

	#http_listener: close({
		custom_error_configuration?: matchN(1, [
			_#defs."/$defs/http_listener/$defs/custom_error_configuration",
			[..._#defs."/$defs/http_listener/$defs/custom_error_configuration"],
		])

		// The ID of the Web Application Firewall Policy which should be used for this HTTP Listener.
		firewall_policy_id?: string

		// The ID of the associated Frontend Configuration.
		frontend_ip_configuration_id?: string

		// The Name of the Frontend IP Configuration used for this HTTP Listener.
		frontend_ip_configuration_name!: string

		// The ID of the associated Frontend Port.
		frontend_port_id?: string

		// The name of the Frontend Port to use for this HTTP Listener.
		frontend_port_name!: string

		// The Hostname which should be used for this HTTP Listener. Setting this value
		// changes Listener Type to 'Multi site'.
		host_name?: string

		// A list of Hostnames which should be used for this HTTP Listener. It allows
		// special wildcard characters.
		host_names?: [...string]

		// The ID of the HTTP Listener.
		id?: string

		// The Name of the HTTP Listener.
		name!: string

		// The Protocol to use for this HTTP Listener.
		protocol!: string

		// Whether Server Name Indication should be required.
		require_sni?: bool

		// The ID of the associated SSL Certificate.
		ssl_certificate_id?: string

		// The name of the associated SSL Certificate which should be used for this HTTP Listener.
		ssl_certificate_name?: string

		// The ID of the associated SSL Profile.
		ssl_profile_id?: string

		// The name of the associated SSL Profile which should be used for this HTTP Listener.
		ssl_profile_name?: string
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

	#listener: close({
		// The ID of the associated Frontend Configuration.
		frontend_ip_configuration_id?: string

		// The Name of the Frontend IP Configuration used for this Listener.
		frontend_ip_configuration_name!: string

		// The ID of the associated Frontend Port.
		frontend_port_id?: string

		// The name of the Frontend Port used for this Listener.
		frontend_port_name!: string

		// A list of Hostnames which should be used for this Listener. It allows special
		// wildcard characters.
		host_names?: [...string]

		// The ID of the Listener.
		id?: string

		// The Name of the Listener.
		name!: string

		// The Protocol to use for this Listener.
		protocol!: string

		// The ID of the associated SSL Certificate.
		ssl_certificate_id?: string

		// The name of the associated SSL Certificate which should be used for this Listener.
		ssl_certificate_name?: string

		// The ID of the associated SSL Profile.
		ssl_profile_id?: string

		// The name of the associated SSL Profile which should be used for this Listener.
		ssl_profile_name?: string
	})

	#private_link_configuration: close({
		ip_configuration!: matchN(1, [
			_#defs."/$defs/private_link_configuration/$defs/ip_configuration",
			list.MinItems(1) & [..._#defs."/$defs/private_link_configuration/$defs/ip_configuration"],
		])

		// The ID of the Private Link configuration.
		id?: string

		// The name of the Private Link configuration.
		name!: string
	})

	#probe: close({
		match?: matchN(1, [_#defs."/$defs/probe/$defs/match", list.MaxItems(1) & [..._#defs."/$defs/probe/$defs/match"]])

		// The hostname used for this Probe. If the Application Gateway is configured
		// for a single site, by default the hostname should be specified as
		// `127.0.0.1`, unless otherwise configured in a custom Probe.
		host?: string

		// The ID of the Probe.
		id?: string

		// The interval between two consecutive probes in seconds.
		interval!: number

		// The minimum number of servers that are always marked as healthy.
		minimum_servers?: number

		// The name of the Probe.
		name!: string

		// The relative URL path of the Probe.
		path?: string

		// Whether the host header should be picked from the backend HTTP settings.
		pick_host_name_from_backend_http_settings?: bool

		// Custom port which will be used for probing the backend servers.
		port?: number

		// The protocol used for this Probe.
		protocol!: string

		// Whether the proxy protocol header is enabled for this Probe.
		proxy_protocol_header_enabled?: bool

		// The timeout in seconds used for this Probe, which indicates when a Probe becomes unhealthy.
		timeout!: number

		// The unhealthy threshold for this Probe, which indicates the amount of retries
		// which should be attempted before a node is deemed unhealthy.
		unhealthy_threshold!: number
	})

	#redirect_configuration: close({
		// The ID of the Redirect Configuration.
		id?: string

		// Whether to include the path in the redirected URL.
		include_path?: bool

		// Whether to include the query string in the redirected URL.
		include_query_string?: bool

		// Unique name of the redirect configuration block.
		name!: string

		// The type of redirect.
		redirect_type!:      string
		target_listener_id?: string

		// The name of the listener to redirect to. Cannot be set if `target_url` is set.
		target_listener_name?: string

		// The URL to redirect the request to. Cannot be set if `target_listener_name` is set.
		target_url?: string
	})

	#request_routing_rule: close({
		// The ID of the associated Backend Address Pool.
		backend_address_pool_id?: string

		// The Name of the Backend Address Pool which should be used for this Routing
		// Rule. Cannot be set if `redirect_configuration_name` is set.
		backend_address_pool_name?: string

		// The ID of the associated Backend HTTP Settings Configuration.
		backend_http_settings_id?: string

		// The Name of the Backend HTTP Settings Collection which should be used for
		// this Routing Rule. Cannot be set if `redirect_configuration_name` is set.
		backend_http_settings_name?: string

		// The ID of the associated HTTP Listener.
		http_listener_id?: string

		// The Name of the HTTP Listener which should be used for this Routing Rule.
		http_listener_name!: string

		// The ID of the Request Routing Rule.
		id?: string

		// The Name of this Request Routing Rule.
		name!: string

		// Rule evaluation order can be dictated by specifying an integer value from `1`
		// to `20000` with `1` being the highest priority and `20000` being the lowest
		// priority.
		priority?: number

		// The ID of the associated Redirect Configuration.
		redirect_configuration_id?: string

		// The Name of the Redirect Configuration which should be used for this Routing
		// Rule. Cannot be set if either `backend_address_pool_name` or
		// `backend_http_settings_name` is set.
		redirect_configuration_name?: string

		// The ID of the associated Rewrite Rule Set.
		rewrite_rule_set_id?: string

		// The Name of the Rewrite Rule Set which should be used for this Routing Rule.
		// Only valid for v2 SKUs.
		rewrite_rule_set_name?: string

		// The Type of Routing that should be used for this Rule.
		rule_type!: string

		// The ID of the associated URL Path Map.
		url_path_map_id?: string

		// The Name of the URL Path Map which should be associated with this Routing Rule.
		url_path_map_name?: string
	})

	#rewrite_rule_set: close({
		rewrite_rule?: matchN(1, [
			_#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule",
			[..._#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule"],
		])

		// The ID of the Rewrite Rule Set.
		id?: string

		// Unique name of the rewrite rule set block.
		name!: string
	})

	#routing_rule: close({
		// The ID of the associated Backend Address Pool.
		backend_address_pool_id?: string

		// The Name of the Backend Address Pool which should be used for this Routing Rule.
		backend_address_pool_name!: string

		// The ID of the associated Backend Settings.
		backend_id?: string

		// The Name of the Backend Settings which should be used for this Routing Rule.
		backend_name!: string

		// The ID of the Routing Rule.
		id?: string

		// The ID of the associated Listener.
		listener_id?: string

		// The Name of the Listener which should be used for this Routing Rule.
		listener_name!: string

		// The Name of this Routing Rule.
		name!: string

		// The routing rule priority, indicating the order in which rules are evaluated.
		priority!: number
	})

	#sku: close({
		// The Capacity of the SKU to use for this Application Gateway. When using a V1
		// SKU this value must be between `1` and `32`, and `1` to `125` for a V2 SKU.
		// When using a `Basic` SKU this property must be between `1` and `2`. This
		// property is optional if `autoscale_configuration` is set.
		capacity?: number

		// The Name of the SKU to use for this Application Gateway.
		name!: string

		// The Tier of the SKU to use for this Application Gateway.
		tier!: string
	})

	#ssl_certificate: close({
		// The base64-encoded PFX certificate data.
		data?: string

		// The ID of the SSL Certificate.
		id?: string

		// The Secret ID of the (base-64 encoded unencrypted PFX) `Secret` or
		// `Certificate` object stored in Azure KeyVault. You need to enable soft
		// delete for Key Vault to use this feature.
		key_vault_secret_id?: string

		// The Name of the SSL certificate that is unique within this Application Gateway.
		name!: string

		// Password for the PFX file specified in data.
		password?: string

		// The Public Certificate Data associated with the SSL Certificate.
		public_cert_data?: string
	})

	#ssl_policy: close({
		// A list of accepted cipher suites.
		cipher_suites?: [...string]

		// A list of SSL Protocols which should be disabled on this Application Gateway.
		disabled_protocols?: [...string]

		// The minimal TLS version.
		min_protocol_version?: string

		// The Name of the Policy e.g. AppGwSslPolicy20170401S. Not compatible with `disabled_protocols`.
		policy_name?: string

		// The Type of the Policy.
		policy_type?: string
	})

	#ssl_profile: close({
		ssl_policy?: matchN(1, [
			_#defs."/$defs/ssl_profile/$defs/ssl_policy",
			list.MaxItems(1) & [..._#defs."/$defs/ssl_profile/$defs/ssl_policy"],
		])

		// The client authentication mode.
		client_authentication_mode?: string
		id?:                         string

		// The name of the SSL Profile that is unique within this Application Gateway.
		name!: string

		// The names of the Trusted Client Certificates that will be used to
		// authenticate requests from clients.
		trusted_client_certificate_names?: [...string]

		// Whether client certificate issuer DN should be verified.
		verify_client_certificate_issuer_dn?: bool

		// The method to check client certificate revocation status.
		verify_client_certificate_revocation?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#trusted_client_certificate: close({
		// The base-64 encoded certificate.
		data!: string
		id?:   string

		// The name of the Trusted Client Certificate that is unique within this Application Gateway.
		name!: string
	})

	#trusted_root_certificate: close({
		// The contents of the Trusted Root Certificate which should be used.
		data?: string
		id?:   string

		// The Secret ID of the (base-64 encoded unencrypted PFX) `Secret` or
		// `Certificate` object stored in Azure KeyVault. You need to enable soft
		// delete for the Key Vault to use this feature.
		key_vault_secret_id?: string

		// The Name of the Trusted Root Certificate to use.
		name!: string
	})

	#url_path_map: close({
		path_rule!: matchN(1, [
			_#defs."/$defs/url_path_map/$defs/path_rule",
			list.MinItems(1) & [..._#defs."/$defs/url_path_map/$defs/path_rule"],
		])

		// The ID of the Default Backend Address Pool.
		default_backend_address_pool_id?: string

		// The Name of the Default Backend Address Pool which should be used for this
		// URL Path Map. Cannot be set if `default_redirect_configuration_name` is set.
		default_backend_address_pool_name?: string

		// The ID of the Default Backend HTTP Settings Collection.
		default_backend_http_settings_id?: string

		// The Name of the Default Backend HTTP Settings Collection which should be used
		// for this URL Path Map. Cannot be set if
		// `default_redirect_configuration_name` is set.
		default_backend_http_settings_name?: string

		// The ID of the Default Redirect Configuration.
		default_redirect_configuration_id?: string

		// The Name of the Default Redirect Configuration which should be used for this
		// URL Path Map. Cannot be set if either `default_backend_address_pool_name` or
		// `default_backend_http_settings_name` is set.
		default_redirect_configuration_name?: string
		default_rewrite_rule_set_id?:         string

		// The Name of the Default Rewrite Rule Set which should be used for this URL
		// Path Map. Only valid for v2 SKUs.
		default_rewrite_rule_set_name?: string

		// The ID of the URL Path Map.
		id?: string

		// The Name of the URL Path Map.
		name!: string
	})

	#waf_configuration: close({
		disabled_rule_group?: matchN(1, [
			_#defs."/$defs/waf_configuration/$defs/disabled_rule_group",
			[..._#defs."/$defs/waf_configuration/$defs/disabled_rule_group"],
		])
		exclusion?: matchN(1, [
			_#defs."/$defs/waf_configuration/$defs/exclusion",
			[..._#defs."/$defs/waf_configuration/$defs/exclusion"],
		])

		// Whether the Web Application Firewall is enabled.
		enabled!: bool

		// The File Upload Limit in MB.
		file_upload_limit_mb?: number

		// The Web Application Firewall Mode.
		firewall_mode!: string

		// The Maximum Request Body Size in KB.
		max_request_body_size_kb?: number

		// Whether Request Body Inspection is enabled.
		request_body_check?: bool

		// The Type of the Rule Set used for this Web Application Firewall.
		rule_set_type?: string

		// The Version of the Rule Set used for this Web Application Firewall.
		rule_set_version!: string
	})

	_#defs: "/$defs/backend_http_settings/$defs/connection_draining": close({
		// The number of seconds connection draining is active.
		drain_timeout_sec!: number

		// If connection draining is enabled.
		enabled!: bool
	})

	_#defs: "/$defs/http_listener/$defs/custom_error_configuration": close({
		// Error page URL of the Application Gateway custom error.
		custom_error_page_url!: string

		// The ID of the Custom Error Configuration.
		id?: string

		// Status code of the Application Gateway custom error.
		status_code!: string
	})

	_#defs: "/$defs/private_link_configuration/$defs/ip_configuration": close({
		// The name of the IP configuration.
		name!: string

		// Whether this is the Primary IP Configuration.
		primary!: bool

		// The Static IP Address which should be used.
		private_ip_address?: string

		// The allocation method used for the Private IP Address.
		private_ip_address_allocation!: string

		// The ID of the subnet the Private Link configuration should connect to.
		subnet_id!: string
	})

	_#defs: "/$defs/probe/$defs/match": close({
		// A snippet from the Response Body which must be present in the Response.
		body?: string

		// A list of allowed status codes for this Health Probe.
		status_code!: [...string]
	})

	_#defs: "/$defs/rewrite_rule_set/$defs/rewrite_rule": close({
		condition?: matchN(1, [
			_#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/condition",
			[..._#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/condition"],
		])
		request_header_configuration?: matchN(1, [
			_#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/request_header_configuration",
			[..._#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/request_header_configuration"],
		])
		response_header_configuration?: matchN(1, [
			_#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/response_header_configuration",
			[..._#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/response_header_configuration"],
		])
		url?: matchN(1, [
			_#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/url",
			list.MaxItems(1) & [..._#defs."/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/url"],
		])

		// Unique name of the rewrite rule block.
		name!: string

		// Rule sequence of the rewrite rule that determines the order of execution in a set.
		rule_sequence!: number
	})

	_#defs: "/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/condition": close({
		// Perform a case in-sensitive comparison.
		ignore_case?: bool

		// Negate the result of the condition evaluation.
		negate?: bool

		// The pattern, either fixed string or regular expression, that evaluates the
		// truthfulness of the condition.
		pattern!: string

		// The
		// [variable](https://learn.microsoft.com/azure/application-gateway/rewrite-http-headers#server-variables)
		// of the condition.
		variable!: string
	})

	_#defs: "/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/request_header_configuration": close({
		// Header name of the header configuration.
		header_name!: string

		// Header value of the header configuration. To delete a request header set this
		// property to an empty string.
		header_value!: string
	})

	_#defs: "/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/response_header_configuration": close({
		// Header name of the header configuration.
		header_name!: string

		// Header value of the header configuration. To delete a response header set
		// this property to an empty string.
		header_value!: string
	})

	_#defs: "/$defs/rewrite_rule_set/$defs/rewrite_rule/$defs/url": close({
		// The components used to rewrite the URL.
		components?: string

		// The URL path to rewrite.
		path?: string

		// The query string to rewrite.
		query_string?: string

		// Whether the URL path map should be reevaluated after this rewrite has been
		// applied. [More info on rewrite
		// configuration](https://learn.microsoft.com/azure/application-gateway/rewrite-http-headers-url#rewrite-configuration).
		reroute?: bool
	})

	_#defs: "/$defs/ssl_profile/$defs/ssl_policy": close({
		// A list of accepted cipher suites.
		cipher_suites?: [...string]

		// A list of SSL Protocols which should be disabled on this Application Gateway.
		disabled_protocols?: [...string]

		// The minimal TLS version.
		min_protocol_version?: string

		// The Name of the Policy e.g. AppGwSslPolicy20170401S. Not compatible with `disabled_protocols`.
		policy_name?: string

		// The Type of the Policy.
		policy_type?: string
	})

	_#defs: "/$defs/url_path_map/$defs/path_rule": close({
		// The ID of the Backend Address Pool used in this Path Rule.
		backend_address_pool_id?: string

		// The Name of the Backend Address Pool to use for this Path Rule. Cannot be set
		// if `redirect_configuration_name` is set.
		backend_address_pool_name?: string

		// The ID of the Backend HTTP Settings Collection used in this Path Rule.
		backend_http_settings_id?: string

		// The Name of the Backend HTTP Settings Collection to use for this Path Rule.
		// Cannot be set if `redirect_configuration_name` is set.
		backend_http_settings_name?: string

		// The ID of the Web Application Firewall Policy which should be used as an HTTP Listener.
		firewall_policy_id?: string

		// The ID of the Path Rule.
		id?: string

		// The Name of the Path Rule.
		name!: string

		// A list of Paths used in this Path Rule.
		paths!: [...string]

		// The ID of the Redirect Configuration used in this Path Rule.
		redirect_configuration_id?: string

		// The Name of a Redirect Configuration to use for this Path Rule. Cannot be set
		// if `backend_address_pool_name` or `backend_http_settings_name` is set.
		redirect_configuration_name?: string

		// The ID of the Rewrite Rule Set used in this Path Rule.
		rewrite_rule_set_id?: string

		// The Name of the Rewrite Rule Set which should be used for this URL Path Map.
		// Only valid for v2 SKUs.
		rewrite_rule_set_name?: string
	})

	_#defs: "/$defs/waf_configuration/$defs/disabled_rule_group": close({
		// The rule group where specific rules should be disabled.
		rule_group_name!: string

		// A list of rules which should be disabled in that group. Disables all rules in
		// the specified group if `rules` is not specified.
		rules?: [...number]
	})

	_#defs: "/$defs/waf_configuration/$defs/exclusion": close({
		// Match variable of the exclusion rule to exclude header, cookie or GET arguments.
		match_variable!: string

		// String value which will be used for the filter operation. If empty will
		// exclude all traffic on this `match_variable`.
		selector?: string

		// Operator which will be used to search in the variable content. If empty will
		// exclude all traffic on this `match_variable`.
		selector_match_operator?: string
	})
}
