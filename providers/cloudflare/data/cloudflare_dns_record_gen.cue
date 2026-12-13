package data

cloudflare_dns_record: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_dns_record")
	close({
		// Comments or notes about the DNS record. This field has no effect on DNS responses.
		comment?: string

		// When the record comment was last modified. Omitted if there is no comment.
		comment_modified_on?: string

		// A valid IPv4 address.
		//
		// A valid IPv6 address.
		//
		// A valid hostname. Must not match the record's name.
		//
		// A valid mail server hostname.
		//
		// A valid name server host name.
		//
		// A single Base64-encoded OpenPGP Transferable Public Key (RFC 4880 Section 11.1)
		//
		// Domain name pointing to the address.
		//
		// Text content for the record. The content must consist of quoted "character
		// strings" (RFC 1035), each with a length of up to 255 bytes. Strings
		// exceeding this allowed maximum length are automatically split.
		//
		// Learn more at <https://www.cloudflare.com/learning/dns/dns-records/dns-txt-record/>.
		//
		// Formatted CAA content. See 'data' to set CAA properties.
		//
		// Formatted CERT content. See 'data' to set CERT properties.
		//
		// Formatted DNSKEY content. See 'data' to set DNSKEY properties.
		//
		// Formatted DS content. See 'data' to set DS properties.
		//
		// Formatted HTTPS content. See 'data' to set HTTPS properties.
		//
		// Formatted LOC content. See 'data' to set LOC properties.
		//
		// Formatted NAPTR content. See 'data' to set NAPTR properties.
		//
		// Formatted SMIMEA content. See 'data' to set SMIMEA properties.
		//
		// Priority, weight, port, and SRV target. See 'data' for setting the individual component values.
		//
		// Formatted SSHFP content. See 'data' to set SSHFP properties.
		//
		// Formatted SVCB content. See 'data' to set SVCB properties.
		//
		// Formatted TLSA content. See 'data' to set TLSA properties.
		//
		// Formatted URI content. See 'data' to set URI properties.
		content?: string

		// When the record was created.
		created_on?: string

		// Components of a CAA record.
		//
		// Components of a CERT record.
		//
		// Components of a DNSKEY record.
		//
		// Components of a DS record.
		//
		// Components of a HTTPS record.
		//
		// Components of a LOC record.
		//
		// Components of a NAPTR record.
		//
		// Components of a SMIMEA record.
		//
		// Components of a SRV record.
		//
		// Components of a SSHFP record.
		//
		// Components of a SVCB record.
		//
		// Components of a TLSA record.
		//
		// Components of a URI record.
		data?: close({
			// Algorithm.
			algorithm?: number

			// Altitude of location in meters.
			altitude?: number

			// Certificate.
			certificate?: string

			// Digest.
			digest?: string

			// Digest Type.
			digest_type?: number

			// Fingerprint.
			fingerprint?: string

			// Flags for the CAA record.
			//
			// Flags.
			flags?: _

			// Key Tag.
			key_tag?: number

			// Degrees of latitude.
			lat_degrees?: number

			// Latitude direction.
			// Available values: "N", "S".
			lat_direction?: string

			// Minutes of latitude.
			lat_minutes?: number

			// Seconds of latitude.
			lat_seconds?: number

			// Degrees of longitude.
			long_degrees?: number

			// Longitude direction.
			// Available values: "E", "W".
			long_direction?: string

			// Minutes of longitude.
			long_minutes?: number

			// Seconds of longitude.
			long_seconds?: number

			// Matching Type.
			matching_type?: number

			// Order.
			order?: number

			// The port of the service.
			port?: number

			// Horizontal precision of location.
			precision_horz?: number

			// Vertical precision of location.
			precision_vert?: number

			// Preference.
			preference?: number

			// Required for MX and URI records; ignored for other record types (but may
			// still be returned by the API). Records with lower priorities are preferred.
			// This field is to be deprecated in favor of the priority field within the
			// data map.
			priority?: number

			// Protocol.
			protocol?: number

			// Public Key.
			public_key?: string

			// Regex.
			regex?: string

			// Replacement.
			replacement?: string

			// Selector.
			selector?: number

			// Service.
			service?: string

			// Size of location in meters.
			size?: number

			// Name of the property controlled by this record (e.g.: issue, issuewild, iodef).
			tag?: string

			// A valid mail server hostname, or "." for a NULL MX record.
			target?: string

			// Type.
			type?: number

			// Usage.
			usage?: number

			// Value of the record. This field's semantics depend on the chosen tag.
			//
			// Value.
			value?: string

			// The record weight.
			weight?: number
		})

		// Identifier.
		dns_record_id?: string
		filter?: close({
			comment?: close({
				// If this parameter is present, only records *without* a comment are returned.
				absent?: string

				// Substring of the DNS record comment. Comment filters are case-insensitive.
				contains?: string

				// Suffix of the DNS record comment. Comment filters are case-insensitive.
				endswith?: string

				// Exact value of the DNS record comment. Comment filters are case-insensitive.
				exact?: string

				// If this parameter is present, only records *with* a comment are returned.
				present?: string

				// Prefix of the DNS record comment. Comment filters are case-insensitive.
				startswith?: string
			})

			// Opaque token for cursor pagination, obtained from `result_info.cursor` of the
			// previous response. An empty value starts cursor pagination. Mutually
			// exclusive with `page` and `prev_cursor`.
			cursor?: string
			content?: close({
				// Substring of the DNS record content. Content filters are case-insensitive.
				contains?: string

				// Suffix of the DNS record content. Content filters are case-insensitive.
				endswith?: string

				// Exact value of the DNS record content. Content filters are case-insensitive.
				exact?: string

				// Prefix of the DNS record content. Content filters are case-insensitive.
				startswith?: string
			})

			// Direction to order DNS records in.
			// Available values: "asc", "desc".
			direction?: string
			name?: close({
				// Substring of the DNS record name. Name filters are case-insensitive.
				contains?: string

				// Suffix of the DNS record name. Name filters are case-insensitive.
				endswith?: string

				// Exact value of the DNS record name. Name filters are case-insensitive.
				exact?: string

				// Prefix of the DNS record name. Name filters are case-insensitive.
				startswith?: string
			})

			// Whether to match all search requirements or at least one (any). If set to
			// `all`, acts like a logical AND between filters. If set to `any`, acts like a
			// logical OR instead. Note that the interaction between tag filters is
			// controlled by the `tag-match` parameter instead.
			// Available values: "any", "all".
			match?: string

			// Opaque token for requesting the previous page in cursor pagination, obtained
			// from `result_info.prev_cursor` of the previous response. Mutually exclusive
			// with `page` and `cursor`.
			prev_cursor?: string

			// Whether the record is receiving the performance and security benefits of Cloudflare.
			proxied?: bool

			// Allows searching in multiple properties of a DNS record simultaneously. This
			// parameter is intended for human users, not automation. Its exact behavior is
			// intentionally left unspecified and is subject to change in the future. This
			// parameter works independently of the `match` setting. For automated
			// searches, please use the other available parameters.
			search?: string

			// Filters the response to records at or below the specified NS delegation name.
			// NS, DS, and NSEC records at the delegation name are excluded because they
			// are not shadowed by that delegation. Those record types are included only
			// when they exist below the delegation. The value must be a non-apex subdomain
			// of the zone. Requires `include_shadow_metadata=true`. See [Shadowed
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
			shadowed_by_name?: string

			// Returns NS records that shadow the given name, searching at the name itself
			// and each of its ancestor names within the zone, excluding the zone apex. The
			// value must be a subdomain of the zone; the zone apex is not accepted. See
			// [Shadowed
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
			shadowing_name?: string
			tag?: close({
				// Name of a tag which must *not* be present on the DNS record. Tag filters are case-insensitive.
				absent?: string

				// A tag and value, of the form `<tag-name>:<tag-value>`. The API will only
				// return DNS records that have a tag named `<tag-name>` whose value contains
				// `<tag-value>`. Tag filters are case-insensitive.
				contains?: string

				// A tag and value, of the form `<tag-name>:<tag-value>`. The API will only
				// return DNS records that have a tag named `<tag-name>` whose value ends with
				// `<tag-value>`. Tag filters are case-insensitive.
				endswith?: string

				// A tag and value, of the form `<tag-name>:<tag-value>`. The API will only
				// return DNS records that have a tag named `<tag-name>` whose value is
				// `<tag-value>`. Tag filters are case-insensitive.
				exact?: string

				// Name of a tag which must be present on the DNS record. Tag filters are case-insensitive.
				present?: string

				// A tag and value, of the form `<tag-name>:<tag-value>`. The API will only
				// return DNS records that have a tag named `<tag-name>` whose value starts
				// with `<tag-value>`. Tag filters are case-insensitive.
				startswith?: string
			})

			// Field to order DNS records by.
			// Available values: "type", "name", "content", "ttl", "proxied", "created_on", "modified_on".
			order?: string

			// Whether to match all tag search requirements or at least one (any). If set to
			// `all`, acts like a logical AND between tag filters. If set to `any`, acts
			// like a logical OR instead. Note that the regular `match` parameter is still
			// used to combine the resulting condition with other filters that aren't
			// related to tags. The legacy `tag-match` parameter is an alias for this
			// parameter.
			// Available values: "any", "all".
			tag_match?: string

			// Record type.
			// Available values: "A", "AAAA", "CAA", "CERT", "CNAME", "DNSKEY", "DS",
			// "HTTPS", "LOC", "MX", "NAPTR", "NS", "OPENPGPKEY", "PTR", "SMIMEA", "SRV",
			// "SSHFP", "SVCB", "TLSA", "TXT", "URI".
			type?: string
		})

		// Identifier.
		id?: string

		// Whether to include shadow metadata in the `meta` field of each record in the
		// response. See [Shadowed
		// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
		include_shadow_metadata?: bool

		// Extra Cloudflare-specific metadata about the record.
		meta?: close({
			// Whether this glue record is not served because a shallower NS delegation
			// takes precedence over the deeper delegation that needs it. Present only when
			// true; reachable glue carries only `is_glue`. See [Unreachable glue
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#unreachable-glue-records).
			dead_glue?: bool

			// Whether this A or AAAA record is glue for a subdomain NS delegation. See
			// [Glue
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#glue-records).
			is_glue?: bool

			// IDs of the NS records that shadow this record. See [Shadowed
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
			shadowed_by?: [...string]

			// Number of records shadowed by this NS delegation. See [Shadowed
			// records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
			shadowed_records_count?: number
		})

		// When the record was last modified.
		modified_on?: string

		// Complete DNS record name, including the zone name, in Punycode.
		name?: string

		// Required for MX and URI records; ignored for other record types (but may
		// still be returned by the API). Records with lower priorities are preferred.
		// This field is to be deprecated in favor of the priority field within the
		// data map.
		priority?: number

		// Enables private network routing to the origin.
		private_routing?: bool

		// Whether the record can be proxied by Cloudflare or not.
		proxiable?: bool

		// Whether the record is receiving the performance and security benefits of Cloudflare.
		proxied?: bool

		// Settings for the DNS record.
		settings?: close({
			// If enabled, causes the CNAME record to be resolved externally and the
			// resulting address records (e.g., A and AAAA) to be returned instead of the
			// CNAME record itself. This setting is unavailable for proxied records, since
			// they are always flattened.
			flatten_cname?: bool

			// When enabled, only A records will be generated, and AAAA records will not be
			// created. This setting is intended for exceptional cases. Note that this
			// option only applies to proxied records and it has no effect on whether
			// Cloudflare communicates with the origin using IPv4 or IPv6.
			ipv4_only?: bool

			// When enabled, only AAAA records will be generated, and A records will not be
			// created. This setting is intended for exceptional cases. Note that this
			// option only applies to proxied records and it has no effect on whether
			// Cloudflare communicates with the origin using IPv4 or IPv6.
			ipv6_only?: bool
		})

		// Custom tags for the DNS record. This field has no effect on DNS responses.
		tags?: [...string]

		// When the record tags were last modified. Omitted if there are no tags.
		tags_modified_on?: string

		// Time To Live (TTL) of the DNS record in seconds. Setting to 1 means
		// 'automatic'. Value must be between 60 and 86400, with the minimum reduced to
		// 30 for Enterprise zones.
		ttl?: number

		// Record type.
		// Available values: "A", "AAAA", "CNAME", "MX", "NS", "OPENPGPKEY", "PTR",
		// "TXT", "CAA", "CERT", "DNSKEY", "DS", "HTTPS", "LOC", "NAPTR", "SMIMEA",
		// "SRV", "SSHFP", "SVCB", "TLSA", "URI".
		type?: string

		// Identifier.
		zone_id?: string
	})
}
