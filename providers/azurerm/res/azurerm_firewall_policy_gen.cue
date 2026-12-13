package res

import "list"

azurerm_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_firewall_policy")
	close({
		dns?:                 matchN(1, [#dns, list.MaxItems(1) & [...#dns]])
		explicit_proxy?:      matchN(1, [#explicit_proxy, list.MaxItems(1) & [...#explicit_proxy]])
		identity?:            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		insights?:            matchN(1, [#insights, list.MaxItems(1) & [...#insights]])
		intrusion_detection?: matchN(1, [#intrusion_detection, list.MaxItems(1) & [...#intrusion_detection]])
		threat_intelligence_allowlist?: matchN(1, [
			#threat_intelligence_allowlist,
			list.MaxItems(1) & [...#threat_intelligence_allowlist],
		])
		timeouts?:        #timeouts
		tls_certificate?: matchN(1, [#tls_certificate, list.MaxItems(1) & [...#tls_certificate]])

		// Whether enable auto learn private IP range.
		auto_learn_private_ranges_enabled?: bool

		// The ID of the base Firewall Policy.
		base_policy_id?: string

		// A list of reference to child Firewall Policies of this Firewall Policy.
		child_policies?: [...string]

		// A list of references to Azure Firewalls that this Firewall Policy is associated with.
		firewalls?: [...string]
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Firewall Policy.
		name!: string

		// A list of private IP ranges to which traffic will not be SNAT.
		private_ip_ranges?: [...string]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A list of references to Firewall Policy Rule Collection Groups that belongs
		// to this Firewall Policy.
		rule_collection_groups?: [...string]

		// The SKU Tier of the Firewall Policy.
		sku?: string

		// Whether SQL Redirect traffic filtering is allowed. Enabling this flag
		// requires no rule using ports between `11000`-`11999`.
		sql_redirect_allowed?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The operation mode for Threat Intelligence.
		threat_intelligence_mode?: string
	})

	#dns: close({
		// Whether to enable DNS proxy on Firewalls attached to this Firewall Policy.
		proxy_enabled?: bool

		// A list of custom DNS servers' IP addresses.
		servers?: [...string]
	})

	#explicit_proxy: close({
		// Whether the pac file port and URL need to be provided.
		enable_pac_file?: bool

		// Whether the explicit proxy is enabled for this Firewall Policy.
		enabled?: bool

		// The port number for explicit HTTP protocol.
		http_port?: number

		// The port number for explicit proxy HTTPS protocol.
		https_port?: number

		// A SAS URL for PAC file.
		pac_file?: string

		// A port number for firewall to serve PAC file.
		pac_file_port?: number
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

	#insights: close({
		log_analytics_workspace?: matchN(1, [
			_#defs."/$defs/insights/$defs/log_analytics_workspace",
			[..._#defs."/$defs/insights/$defs/log_analytics_workspace"],
		])

		// The ID of the default Log Analytics Workspace that the Firewalls associated
		// with this Firewall Policy will send their logs to, when there is no location
		// matches in the `log_analytics_workspace`.
		default_log_analytics_workspace_id!: string

		// Whether the insights functionality is enabled for this Firewall Policy.
		enabled!: bool

		// The log retention period in days.
		retention_in_days?: number
	})

	#intrusion_detection: close({
		signature_overrides?: matchN(1, [
			_#defs."/$defs/intrusion_detection/$defs/signature_overrides",
			[..._#defs."/$defs/intrusion_detection/$defs/signature_overrides"],
		])
		traffic_bypass?: matchN(1, [
			_#defs."/$defs/intrusion_detection/$defs/traffic_bypass",
			[..._#defs."/$defs/intrusion_detection/$defs/traffic_bypass"],
		])

		// In which mode you want to run intrusion detection: `Off`, `Alert` or `Deny`.
		mode?: string

		// A list of Private IP address ranges to identify traffic direction. By
		// default, only ranges defined by IANA RFC 1918 are considered private IP
		// addresses.
		private_ranges?: [...string]
	})

	#threat_intelligence_allowlist: close({
		// A list of FQDNs that will be skipped for threat detection.
		fqdns?: [...string]

		// A list of IP addresses or CIDR ranges that will be skipped for threat detection.
		ip_addresses?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#tls_certificate: close({
		// The Secret Identifier (URI) of the certificate stored in Azure Key Vault,
		// either as a secret or certificate.
		key_vault_secret_id!: string

		// The name of the certificate.
		name!: string
	})

	_#defs: "/$defs/insights/$defs/log_analytics_workspace": close({
		// The Azure Region in which to provision the resource.
		firewall_location!: string

		// The ID of the Log Analytics Workspace that the Firewalls associated with this
		// Firewall Policy will send their logs to when their locations match the
		// `firewall_location`.
		id!: string
	})

	_#defs: "/$defs/intrusion_detection/$defs/signature_overrides": close({
		// 12-digit number (ID) which identifies your signature.
		id?: string

		// State can be any of `Off`, `Alert` or `Deny`.
		state?: string
	})

	_#defs: "/$defs/intrusion_detection/$defs/traffic_bypass": close({
		// The description for this bypass traffic setting.
		description?: string

		// A list of destination IP addresses that shall be bypassed by intrusion detection.
		destination_addresses?: [...string]

		// A list of destination IP groups that shall be bypassed by intrusion detection.
		destination_ip_groups?: [...string]

		// A list of destination IP ports that shall be bypassed by intrusion detection.
		destination_ports?: [...string]

		// The name which should be used for this bypass traffic setting.
		name!: string

		// The protocols any of `ANY`, `TCP`, `ICMP`, `UDP` that shall be bypassed by intrusion detection.
		protocol!: string

		// A list of source addresses that shall be bypassed by intrusion detection.
		source_addresses?: [...string]

		// A list of source IP groups that shall be bypassed by intrusion detection.
		source_ip_groups?: [...string]
	})
}
