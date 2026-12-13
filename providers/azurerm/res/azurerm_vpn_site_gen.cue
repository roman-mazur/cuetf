package res

import "list"

azurerm_vpn_site: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vpn_site")
	close({
		link?:        matchN(1, [#link, [...#link]])
		o365_policy?: matchN(1, [#o365_policy, list.MaxItems(1) & [...#o365_policy]])
		timeouts?:    #timeouts

		// A list of IP address CIDRs that are located on your on-premises site. Traffic
		// destined for these address spaces is routed to your local site.
		address_cidrs?: [...string]

		// The model of the VPN device.
		device_model?: string

		// The name of the VPN device vendor.
		device_vendor?: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this VPN Site.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Virtual Wan where this VPN site resides in.
		virtual_wan_id!: string
	})

	#link: close({
		bgp?: matchN(1, [_#defs."/$defs/link/$defs/bgp", list.MaxItems(1) & [..._#defs."/$defs/link/$defs/bgp"]])

		// The FQDN of this VPN Site Link.
		fqdn?: string

		// The ID of the VPN Site Link.
		id?: string

		// The IP address of this VPN Site Link.
		ip_address?: string

		// The name which should be used for this VPN Site Link.
		name!: string

		// The name of the physical link at the VPN Site. Example: `ATT`, `Verizon`.
		provider_name?: string

		// The speed of the VPN device at the branch location in unit of mbps.
		speed_in_mbps?: number
	})

	#o365_policy: close({
		traffic_category?: matchN(1, [
			_#defs."/$defs/o365_policy/$defs/traffic_category",
			list.MaxItems(1) & [..._#defs."/$defs/o365_policy/$defs/traffic_category"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/link/$defs/bgp": close({
		// The BGP speaker's ASN.
		asn!: number

		// The BGP peering IP address.
		peering_address!: string
	})

	_#defs: "/$defs/o365_policy/$defs/traffic_category": close({
		// Whether allow endpoint is enabled. The `Allow` endpoint is required for
		// connectivity to specific O365 services and features, but are not as
		// sensitive to network performance and latency as other endpoint types.
		allow_endpoint_enabled?: bool

		// Whether default endpoint is enabled. The `Default` endpoint represents O365
		// services and dependencies that do not require any optimization, and can be
		// treated by customer networks as normal Internet bound traffic.
		default_endpoint_enabled?: bool

		// Whether optimize endpoint is enabled. The `Optimize` endpoint is required for
		// connectivity to every O365 service and represents the O365 scenario that is
		// the most sensitive to network performance, latency, and availability.
		optimize_endpoint_enabled?: bool
	})
}
