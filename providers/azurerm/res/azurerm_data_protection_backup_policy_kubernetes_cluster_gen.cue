package res

import "list"

azurerm_data_protection_backup_policy_kubernetes_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_policy_kubernetes_cluster")
	close({
		default_retention_rule!: matchN(1, [
			#default_retention_rule,
			list.MaxItems(1) & list.MinItems(1) & [...#default_retention_rule],
		])
		retention_rule?: matchN(1, [#retention_rule, [...#retention_rule]])
		timeouts?:       #timeouts

		// A list of repeating time interval. It supports weekly backup. It should
		// follow `ISO 8601` repeating time interval.
		backup_repeating_time_intervals!: [...string]
		id?:                              string

		// The name which should be used for the Backup Policy Kubernetes Cluster.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Time Zone which should be used by the backup schedule.
		time_zone?: string

		// The name of the Backup Vault where the Backup Policy Kubernetes Cluster should exist.
		vault_name!: string
	})

	#default_retention_rule: close({
		life_cycle!: matchN(1, [
			_#defs."/$defs/default_retention_rule/$defs/life_cycle",
			list.MinItems(1) & [..._#defs."/$defs/default_retention_rule/$defs/life_cycle"],
		])
	})

	#retention_rule: close({
		criteria!: matchN(1, [
			_#defs."/$defs/retention_rule/$defs/criteria",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/retention_rule/$defs/criteria"],
		])
		life_cycle!: matchN(1, [
			_#defs."/$defs/retention_rule/$defs/life_cycle",
			list.MinItems(1) & [..._#defs."/$defs/retention_rule/$defs/life_cycle"],
		])

		// The name which should be used for this retention rule.
		name!: string

		// The priority of the rule. The priority number must be unique for each rule.
		// The lower the priority number, the higher the priority of the rule.
		priority!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	_#defs: "/$defs/default_retention_rule/$defs/life_cycle": close({
		// The type of data store.
		data_store_type!: string

		// The retention duration up to which the backups are to be retained in the data
		// stores. It should follow `ISO 8601` duration format.
		duration!: string
	})

	_#defs: "/$defs/retention_rule/$defs/criteria": close({
		// These values mean the first successful backup of the day/week/month/year.
		absolute_criteria?: string
		days_of_week?:      [...string]
		months_of_year?:    [...string]

		// A list of backup times for backup in the `RFC3339` format.
		scheduled_backup_times?: [...string]
		weeks_of_month?:         [...string]
	})

	_#defs: "/$defs/retention_rule/$defs/life_cycle": close({
		// The type of data store.
		data_store_type!: string

		// The retention duration up to which the backups are to be retained in the data
		// stores. It should follow `ISO 8601` duration format.
		duration!: string
	})
}
