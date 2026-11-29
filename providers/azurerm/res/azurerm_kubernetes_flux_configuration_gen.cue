package res

import "list"

azurerm_kubernetes_flux_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_flux_configuration")
	close({
		blob_storage?:                      matchN(1, [#blob_storage, list.MaxItems(1) & [...#blob_storage]])
		bucket?:                            matchN(1, [#bucket, list.MaxItems(1) & [...#bucket]])
		git_repository?:                    matchN(1, [#git_repository, list.MaxItems(1) & [...#git_repository]])
		kustomizations!:                    matchN(1, [#kustomizations, list.MinItems(1) & [...#kustomizations]])
		timeouts?:                          #timeouts
		cluster_id!:                        string
		continuous_reconciliation_enabled?: bool
		id?:                                string
		name!:                              string
		namespace!:                         string
		scope?:                             string
	})

	#blob_storage: close({
		managed_identity?: matchN(1, [
			_#defs."/$defs/blob_storage/$defs/managed_identity",
			list.MaxItems(1) & [..._#defs."/$defs/blob_storage/$defs/managed_identity"],
		])
		service_principal?: matchN(1, [
			_#defs."/$defs/blob_storage/$defs/service_principal",
			list.MaxItems(1) & [..._#defs."/$defs/blob_storage/$defs/service_principal"],
		])
		account_key?:              string
		container_id!:             string
		local_auth_reference?:     string
		sas_token?:                string
		sync_interval_in_seconds?: number
		timeout_in_seconds?:       number
	})

	#bucket: close({
		access_key?:               string
		bucket_name!:              string
		local_auth_reference?:     string
		secret_key_base64?:        string
		sync_interval_in_seconds?: number
		timeout_in_seconds?:       number
		tls_enabled?:              bool
		url!:                      string
	})

	#git_repository: close({
		https_ca_cert_base64?:     string
		https_key_base64?:         string
		https_user?:               string
		local_auth_reference?:     string
		provider?:                 string
		reference_type!:           string
		reference_value!:          string
		ssh_known_hosts_base64?:   string
		ssh_private_key_base64?:   string
		sync_interval_in_seconds?: number
		timeout_in_seconds?:       number
		url!:                      string
	})

	#kustomizations: close({
		post_build?: matchN(1, [
			_#defs."/$defs/kustomizations/$defs/post_build",
			list.MaxItems(1) & [..._#defs."/$defs/kustomizations/$defs/post_build"],
		])
		depends_on?:                 [...string]
		garbage_collection_enabled?: bool
		name!:                       string
		path?:                       string
		recreating_enabled?:         bool
		retry_interval_in_seconds?:  number
		sync_interval_in_seconds?:   number
		timeout_in_seconds?:         number
		wait?:                       bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/blob_storage/$defs/managed_identity": close({client_id!: string})

	_#defs: "/$defs/blob_storage/$defs/service_principal": close({
		client_certificate_base64?:     string
		client_certificate_password?:   string
		client_certificate_send_chain?: bool
		client_id!:                     string
		client_secret?:                 string
		tenant_id!:                     string
	})

	_#defs: "/$defs/kustomizations/$defs/post_build": close({
		substitute_from?: matchN(1, [
			_#defs."/$defs/kustomizations/$defs/post_build/$defs/substitute_from",
			[..._#defs."/$defs/kustomizations/$defs/post_build/$defs/substitute_from"],
		])
		substitute?: [string]: string
	})

	_#defs: "/$defs/kustomizations/$defs/post_build/$defs/substitute_from": close({
		kind!:     string
		name!:     string
		optional?: bool
	})
}
