package res

import "list"

azurerm_site_recovery_replication_recovery_plan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_replication_recovery_plan")
	close({
		azure_to_azure_settings?: matchN(1, [#azure_to_azure_settings, list.MaxItems(1) & [...#azure_to_azure_settings]])
		boot_recovery_group!: matchN(1, [#boot_recovery_group, list.MinItems(1) & [...#boot_recovery_group]])
		failover_recovery_group!: matchN(1, [
			#failover_recovery_group,
			list.MaxItems(1) & list.MinItems(1) & [...#failover_recovery_group],
		])
		shutdown_recovery_group!: matchN(1, [
			#shutdown_recovery_group,
			list.MaxItems(1) & list.MinItems(1) & [...#shutdown_recovery_group],
		])
		timeouts?: #timeouts
		id?:       string

		// The name of the Replication Plan. The name can contain only letters, numbers,
		// and hyphens. It should start with a letter and end with a letter or a
		// number. Can be a maximum of 63 characters.
		name!: string

		// The ID of the vault that should be updated.
		recovery_vault_id!: string

		// ID of source fabric to be recovered from.
		source_recovery_fabric_id!: string

		// ID of target fabric to recover.
		target_recovery_fabric_id!: string
	})

	#azure_to_azure_settings: close({
		// The Edge Zone within the Azure Region where the VM exists.
		primary_edge_zone?: string

		// The Availability Zone in which the VM is located.
		primary_zone?: string

		// The Edge Zone within the Azure Region where the VM is recovered.
		recovery_edge_zone?: string

		// The Availability Zone in which the VM is recovered.
		recovery_zone?: string
	})

	#boot_recovery_group: close({
		post_action?: matchN(1, [
			_#defs."/$defs/boot_recovery_group/$defs/post_action",
			[..._#defs."/$defs/boot_recovery_group/$defs/post_action"],
		])
		pre_action?: matchN(1, [
			_#defs."/$defs/boot_recovery_group/$defs/pre_action",
			[..._#defs."/$defs/boot_recovery_group/$defs/pre_action"],
		])

		// One or more protected VM IDs.
		replicated_protected_items?: [...string]
	})

	#failover_recovery_group: close({
		post_action?: matchN(1, [
			_#defs."/$defs/failover_recovery_group/$defs/post_action",
			[..._#defs."/$defs/failover_recovery_group/$defs/post_action"],
		])
		pre_action?: matchN(1, [
			_#defs."/$defs/failover_recovery_group/$defs/pre_action",
			[..._#defs."/$defs/failover_recovery_group/$defs/pre_action"],
		])
	})

	#shutdown_recovery_group: close({
		post_action?: matchN(1, [
			_#defs."/$defs/shutdown_recovery_group/$defs/post_action",
			[..._#defs."/$defs/shutdown_recovery_group/$defs/post_action"],
		])
		pre_action?: matchN(1, [
			_#defs."/$defs/shutdown_recovery_group/$defs/pre_action",
			[..._#defs."/$defs/shutdown_recovery_group/$defs/pre_action"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/boot_recovery_group/$defs/post_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})

	_#defs: "/$defs/boot_recovery_group/$defs/pre_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})

	_#defs: "/$defs/failover_recovery_group/$defs/post_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})

	_#defs: "/$defs/failover_recovery_group/$defs/pre_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})

	_#defs: "/$defs/shutdown_recovery_group/$defs/post_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})

	_#defs: "/$defs/shutdown_recovery_group/$defs/pre_action": close({
		// The fabric location of runbook or script. It must not be specified when
		// `type` is `ManualActionDetails`.
		fabric_location?: string

		// Directions of fail over.
		fail_over_directions!: [...string]

		// Types of fail over.
		fail_over_types!: [...string]

		// Instructions of manual action.
		manual_action_instruction?: string

		// Name of the Action.
		name!: string

		// ID of runbook.
		runbook_id?: string

		// Path of action script.
		script_path?: string

		// Type of the action detail.
		type!: string
	})
}
