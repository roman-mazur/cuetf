package res

import "list"

azurerm_firewall_policy_rule_collection_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_firewall_policy_rule_collection_group")
	close({
		application_rule_collection?: matchN(1, [#application_rule_collection, [...#application_rule_collection]])
		nat_rule_collection?:         matchN(1, [#nat_rule_collection, [...#nat_rule_collection]])
		network_rule_collection?:     matchN(1, [#network_rule_collection, [...#network_rule_collection]])
		timeouts?:                    #timeouts

		// The ID of the Firewall Policy where the Firewall Policy Rule Collection Group should exist.
		firewall_policy_id!: string
		id?:                 string

		// The name which should be used for this Firewall Policy Rule Collection Group.
		name!: string

		// The priority of the Firewall Policy Rule Collection Group.
		priority!: number
	})

	#application_rule_collection: close({
		rule!: matchN(1, [
			_#defs."/$defs/application_rule_collection/$defs/rule",
			list.MinItems(1) & [..._#defs."/$defs/application_rule_collection/$defs/rule"],
		])

		// The action to take for the application rules in this collection.
		action!: string

		// The name which should be used for this application rule collection.
		name!: string

		// The priority of the application rule collection.
		priority!: number
	})

	#nat_rule_collection: close({
		rule!: matchN(1, [
			_#defs."/$defs/nat_rule_collection/$defs/rule",
			list.MinItems(1) & [..._#defs."/$defs/nat_rule_collection/$defs/rule"],
		])

		// The action to take for the NAT rules in this collection.
		action!: string

		// The name which should be used for this NAT rule collection.
		name!: string

		// The priority of the NAT rule collection.
		priority!: number
	})

	#network_rule_collection: close({
		rule!: matchN(1, [
			_#defs."/$defs/network_rule_collection/$defs/rule",
			list.MinItems(1) & [..._#defs."/$defs/network_rule_collection/$defs/rule"],
		])

		// The action to take for the network rules in this collection.
		action!: string

		// The name which should be used for this network rule collection.
		name!: string

		// The priority of the network rule collection.
		priority!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/application_rule_collection/$defs/rule": close({
		http_headers?: matchN(1, [
			_#defs."/$defs/application_rule_collection/$defs/rule/$defs/http_headers",
			[..._#defs."/$defs/application_rule_collection/$defs/rule/$defs/http_headers"],
		])
		protocols?: matchN(1, [
			_#defs."/$defs/application_rule_collection/$defs/rule/$defs/protocols",
			[..._#defs."/$defs/application_rule_collection/$defs/rule/$defs/protocols"],
		])
		description?:           string
		destination_addresses?: [...string]
		destination_fqdn_tags?: [...string]
		destination_fqdns?:     [...string]
		destination_urls?:      [...string]
		name!:                  string
		source_addresses?:      [...string]
		source_ip_groups?:      [...string]
		terminate_tls?:         bool
		web_categories?:        [...string]
	})

	_#defs: "/$defs/application_rule_collection/$defs/rule/$defs/http_headers": close({
		// The name of the header.
		name!: string

		// The value of the value.
		value!: string
	})

	_#defs: "/$defs/application_rule_collection/$defs/rule/$defs/protocols": close({
		// Port number of the protocol.
		port!: number

		// Protocol type.
		type!: string
	})

	_#defs: "/$defs/nat_rule_collection/$defs/rule": close({
		description?:         string
		destination_address?: string
		destination_ports?:   [...string]
		name!:                string
		protocols!:           [...string]
		source_addresses?:    [...string]
		source_ip_groups?:    [...string]
		translated_address?:  string
		translated_fqdn?:     string
		translated_port!:     number
	})

	_#defs: "/$defs/network_rule_collection/$defs/rule": close({
		description?:           string
		destination_addresses?: [...string]
		destination_fqdns?:     [...string]
		destination_ip_groups?: [...string]
		destination_ports!:     [...string]
		name!:                  string
		protocols!:             [...string]
		source_addresses?:      [...string]
		source_ip_groups?:      [...string]
	})
}
