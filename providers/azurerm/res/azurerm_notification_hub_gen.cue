package res

import "list"

azurerm_notification_hub: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_notification_hub")
	close({
		apns_credential?:    matchN(1, [#apns_credential, list.MaxItems(1) & [...#apns_credential]])
		browser_credential?: matchN(1, [#browser_credential, list.MaxItems(1) & [...#browser_credential]])
		gcm_credential?:     matchN(1, [#gcm_credential, list.MaxItems(1) & [...#gcm_credential]])
		timeouts?:           #timeouts
		id?:                 string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name to use for this Notification Hub.
		name!: string

		// The name of the Notification Hub Namespace in which to create this Notification Hub.
		namespace_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#apns_credential: close({
		// The Application Mode which defines which server the APNS Messages should be sent to.
		application_mode!: string

		// The Bundle ID of the iOS/macOS application to send push notifications for,
		// such as `com.hashicorp.example`.
		bundle_id!: string

		// The Apple Push Notifications Service (APNS) Key.
		key_id!: string

		// The ID of the team the Token belongs to.
		team_id!: string

		// The Push Token associated with the Apple Developer Account. This is the
		// contents of the `key` downloaded from [the Apple Developer
		// Portal](https://developer.apple.com/account/ios/authkey/) between the
		// `-----BEGIN PRIVATE KEY-----` and `-----END PRIVATE KEY-----` blocks.
		token!: string
	})

	#browser_credential: close({
		// The subject name of web push.
		subject!: string

		// The Voluntary Application Server Identification (VAPID) private key.
		vapid_private_key!: string

		// The Voluntary Application Server Identification (VAPID) public key.
		vapid_public_key!: string
	})

	#gcm_credential: close({
		// The API Key associated with the Google Cloud Messaging service.
		api_key!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
