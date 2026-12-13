package res

import "list"

azurerm_shared_image_version: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_shared_image_version")
	close({
		target_region!: matchN(1, [#target_region, list.MinItems(1) & [...#target_region]])
		timeouts?:      #timeouts
		uefi?:          matchN(1, [#uefi, list.MaxItems(1) & [...#uefi]])

		// URI of the Azure Storage Blob used to create the Image Version.
		blob_uri?: string

		// Whether this Shared Image Version can be deleted from the Azure Regions this is replicated to.
		deletion_of_replicated_locations_enabled?: bool

		// The end of life date in RFC3339 format of the Image Version.
		end_of_life_date?: string

		// Whether this Image Version should be excluded from the `latest` filter. If
		// set to `true` this Image Version won't be returned for the `latest` version.
		exclude_from_latest?: bool

		// The name of the Shared Image Gallery in which the Shared Image exists.
		gallery_name!: string
		id?:           string

		// The name of the Shared Image within the Shared Image Gallery in which this
		// Version should be created.
		image_name!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the Managed Image or Virtual Machine ID which should be used for
		// this Shared Image Version.
		managed_image_id?: string

		// The version number for this Image Version, such as `1.0.0`.
		name!: string

		// The ID of the OS disk snapshot which should be used for this Shared Image Version.
		os_disk_snapshot_id?: string

		// Mode to be used for replication.
		replication_mode?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Storage Account where the Blob exists.
		storage_account_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#target_region: close({
		// The ID of the Disk Encryption Set to encrypt the Image Version in the target region.
		disk_encryption_set_id?: string

		// Whether this Shared Image Version should be excluded when querying for the `latest` version.
		exclude_from_latest_enabled?: bool

		// The Azure Region in which this Image Version should exist.
		name!: string

		// The number of replicas of the Image Version to be created per region.
		regional_replica_count!: number

		// The Storage Account type for the image version. You can store all of your
		// image version replicas in Zone Redundant Storage by specifying
		// `Standard_ZRS`.
		storage_account_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#uefi: close({
		additional_signatures?: matchN(1, [
			_#defs."/$defs/uefi/$defs/additional_signatures",
			list.MaxItems(1) & [..._#defs."/$defs/uefi/$defs/additional_signatures"],
		])

		// A list of UEFI signature template names to include in the UEFI settings.
		signature_template_names!: [...string]
	})

	_#defs: "/$defs/uefi/$defs/additional_signatures": close({
		db?: matchN(1, [
			_#defs."/$defs/uefi/$defs/additional_signatures/$defs/db",
			[..._#defs."/$defs/uefi/$defs/additional_signatures/$defs/db"],
		])
		dbx?: matchN(1, [
			_#defs."/$defs/uefi/$defs/additional_signatures/$defs/dbx",
			[..._#defs."/$defs/uefi/$defs/additional_signatures/$defs/dbx"],
		])
		kek?: matchN(1, [
			_#defs."/$defs/uefi/$defs/additional_signatures/$defs/kek",
			[..._#defs."/$defs/uefi/$defs/additional_signatures/$defs/kek"],
		])
		pk?: matchN(1, [
			_#defs."/$defs/uefi/$defs/additional_signatures/$defs/pk",
			list.MaxItems(1) & [..._#defs."/$defs/uefi/$defs/additional_signatures/$defs/pk"],
		])
	})

	_#defs: "/$defs/uefi/$defs/additional_signatures/$defs/db": close({
		// The type of key signature.
		type!: string

		// A list of Base64-encoded values for this key. For `x509` keys this is the
		// DER-encoded certificate, for `sha256` keys this is the hash.
		values_base64!: [...string]
	})

	_#defs: "/$defs/uefi/$defs/additional_signatures/$defs/dbx": close({
		// The type of key signature.
		type!: string

		// A list of Base64-encoded values for this key. For `x509` keys this is the
		// DER-encoded certificate, for `sha256` keys this is the hash.
		values_base64!: [...string]
	})

	_#defs: "/$defs/uefi/$defs/additional_signatures/$defs/kek": close({
		// The type of key signature.
		type!: string

		// A list of Base64-encoded values for this key. For `x509` keys this is the
		// DER-encoded certificate, for `sha256` keys this is the hash.
		values_base64!: [...string]
	})

	_#defs: "/$defs/uefi/$defs/additional_signatures/$defs/pk": close({
		// The type of key signature.
		type!: string

		// A list of Base64-encoded values for this key. For `x509` keys this is the
		// DER-encoded certificate, for `sha256` keys this is the hash.
		values_base64!: [...string]
	})
}
