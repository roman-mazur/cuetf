package res

import "list"

azurerm_storage_management_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_management_policy")
	close({
		rule?:     matchN(1, [#rule, [...#rule]])
		timeouts?: #timeouts
		id?:       string

		// The ID of the Storage Account to apply the management policy to.
		storage_account_id!: string
	})

	#rule: close({
		actions!: matchN(1, [
			_#defs."/$defs/rule/$defs/actions",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/rule/$defs/actions"],
		])
		filters!: matchN(1, [
			_#defs."/$defs/rule/$defs/filters",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/rule/$defs/filters"],
		])

		// Boolean to specify whether the rule is enabled.
		enabled!: bool

		// The name of the rule. Rule name is case-sensitive.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rule/$defs/actions": close({
		base_blob?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/base_blob",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/base_blob"],
		])
		snapshot?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/snapshot",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/snapshot"],
		])
		version?: matchN(1, [
			_#defs."/$defs/rule/$defs/actions/$defs/version",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/actions/$defs/version"],
		])
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/base_blob": close({
		// Whether a blob should automatically be tiered from cool back to hot if it's
		// accessed again after being tiered to cool.
		auto_tier_to_hot_from_cool_enabled?: bool

		// The age in days after creation to delete the blob.
		delete_after_days_since_creation_greater_than?: number

		// The age in days after last access time to delete the blob.
		delete_after_days_since_last_access_time_greater_than?: number

		// The age in days after last modification to delete the blob.
		delete_after_days_since_modification_greater_than?: number

		// The age in days after creation to archive storage. Supports blob currently at Hot or Cool tier.
		tier_to_archive_after_days_since_creation_greater_than?: number

		// The age in days after last access time to tier blobs to archive storage.
		// Supports blob currently at Hot or Cool tier.
		tier_to_archive_after_days_since_last_access_time_greater_than?: number

		// The age in days after last tier change to the blobs to skip to be archived.
		tier_to_archive_after_days_since_last_tier_change_greater_than?: number

		// The age in days after last modification to tier blobs to archive storage.
		// Supports blob currently at Hot or Cool tier.
		tier_to_archive_after_days_since_modification_greater_than?: number

		// The age in days after creation to cold storage. Supports blob currently at Hot tier.
		tier_to_cold_after_days_since_creation_greater_than?: number

		// The age in days after last access time to tier blobs to cold storage.
		// Supports blob currently at Hot tier.
		tier_to_cold_after_days_since_last_access_time_greater_than?: number

		// The age in days after last modification to tier blobs to cold storage.
		// Supports blob currently at Hot tier.
		tier_to_cold_after_days_since_modification_greater_than?: number

		// The age in days after creation to cool storage. Supports blob currently at Hot tier.
		tier_to_cool_after_days_since_creation_greater_than?: number

		// The age in days after last access time to tier blobs to cool storage.
		// Supports blob currently at Hot tier.
		tier_to_cool_after_days_since_last_access_time_greater_than?: number

		// The age in days after last modification to tier blobs to cool storage.
		// Supports blob currently at Hot tier.
		tier_to_cool_after_days_since_modification_greater_than?: number
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/snapshot": close({
		// The age in days after creation to tier blob snapshot to archive storage.
		change_tier_to_archive_after_days_since_creation?: number

		// The age in days after creation to tier blob snapshot to cool storage.
		change_tier_to_cool_after_days_since_creation?: number

		// The age in days after creation to delete the blob snapshot.
		delete_after_days_since_creation_greater_than?: number

		// The age in days after last tier change to the blobs to skip to be archived.
		tier_to_archive_after_days_since_last_tier_change_greater_than?: number

		// The age in days after creation to cold storage. Supports blob currently at Hot tier.
		tier_to_cold_after_days_since_creation_greater_than?: number
	})

	_#defs: "/$defs/rule/$defs/actions/$defs/version": close({
		// The age in days after creation to tier blob version to archive storage.
		change_tier_to_archive_after_days_since_creation?: number

		// The age in days creation create to tier blob version to cool storage.
		change_tier_to_cool_after_days_since_creation?: number

		// The age in days after creation to delete the blob version.
		delete_after_days_since_creation?: number

		// The age in days after last tier change to the blobs to skip to be archived.
		tier_to_archive_after_days_since_last_tier_change_greater_than?: number

		// The age in days after creation to cold storage. Supports blob currently at Hot tier.
		tier_to_cold_after_days_since_creation_greater_than?: number
	})

	_#defs: "/$defs/rule/$defs/filters": close({
		match_blob_index_tag?: matchN(1, [
			_#defs."/$defs/rule/$defs/filters/$defs/match_blob_index_tag",
			[..._#defs."/$defs/rule/$defs/filters/$defs/match_blob_index_tag"],
		])

		// An array of predefined values.
		blob_types!: [...string]

		// An array of strings for prefixes to be matched.
		prefix_match?: [...string]
	})

	_#defs: "/$defs/rule/$defs/filters/$defs/match_blob_index_tag": close({
		// The filter tag name used for tag based filtering for blob objects.
		name!: string

		// The comparison operator which is used for object comparison and filtering.
		operation?: string

		// The filter tag value used for tag based filtering for blob objects.
		value!: string
	})
}
