package res

import "list"

azurerm_storage_account_local_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_storage_account_local_user")
	close({
		permission_scope?:   matchN(1, [#permission_scope, [...#permission_scope]])
		ssh_authorized_key?: matchN(1, [#ssh_authorized_key, [...#ssh_authorized_key]])
		timeouts?:           #timeouts

		// The home directory of the Storage Account Local User.
		home_directory?: string
		id?:             string

		// The name which should be used for this Storage Account Local User.
		name!: string

		// The value of the password, which is only available when `ssh_password_enabled` is set to `true`.
		password?: string

		// The unique Security Identifier of this Storage Account Local User.
		sid?: string

		// Whether SSH Key Authentication is enabled.
		ssh_key_enabled?: bool

		// Whether SSH Password Authentication is enabled.
		ssh_password_enabled?: bool

		// The ID of the Storage Account that this Storage Account Local User resides in.
		storage_account_id!: string
	})

	#permission_scope: close({
		permissions!: matchN(1, [
			_#defs."/$defs/permission_scope/$defs/permissions",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/permission_scope/$defs/permissions"],
		])

		// The container name (when `service` is set to `blob`) or the file share name
		// (when `service` is set to `file`), used by the Storage Account Local User.
		resource_name!: string

		// The storage service used by this Storage Account Local User.
		service!: string
	})

	#ssh_authorized_key: close({
		// The description of this SSH authorized key.
		description?: string

		// The public key value of this SSH authorized key.
		key!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/permission_scope/$defs/permissions": close({
		// Whether the Local User has the create permission for this scope.
		create?: bool

		// Whether the Local User has the delete permission for this scope.
		delete?: bool

		// Whether the Local User has the list permission for this scope.
		list?: bool

		// Whether the Local User has the read permission for this scope.
		read?: bool

		// Whether the Local User has the write permission for this scope.
		write?: bool
	})
}
