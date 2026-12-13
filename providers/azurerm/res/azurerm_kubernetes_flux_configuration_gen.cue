package res

import "list"

azurerm_kubernetes_flux_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_kubernetes_flux_configuration")
	close({
		blob_storage?:   matchN(1, [#blob_storage, list.MaxItems(1) & [...#blob_storage]])
		bucket?:         matchN(1, [#bucket, list.MaxItems(1) & [...#bucket]])
		git_repository?: matchN(1, [#git_repository, list.MaxItems(1) & [...#git_repository]])
		kustomizations!: matchN(1, [#kustomizations, list.MinItems(1) & [...#kustomizations]])
		timeouts?:       #timeouts

		// The Cluster ID.
		cluster_id!: string

		// Whether the configuration will keep its reconciliation of its kustomizations
		// and sources with the repository.
		continuous_reconciliation_enabled?: bool
		id?:                                string

		// The name which should be used for this Kubernetes Flux Configuration.
		name!: string

		// The namespace to which this configuration is installed to.
		namespace!: string

		// The scope at which the operator will be installed.
		scope?: string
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

		// The account key (shared key) to access the Storage Account.
		account_key?: string

		// The Azure Blob container ID.
		container_id!: string

		// The name of a local secret on the Kubernetes cluster to use as the
		// authentication secret rather than the managed or user-provided configuration
		// secrets.
		local_auth_reference?: string

		// The shared access token to access the Storage Container.
		sas_token?: string

		// The interval at which to re-reconcile the cluster Azure Blob source with the remote.
		sync_interval_in_seconds?: number

		// The maximum time to attempt to reconcile the cluster Azure Blob source with the remote.
		timeout_in_seconds?: number
	})

	#bucket: close({
		// The plaintext access key used to securely access the S3 bucket.
		access_key?: string

		// The bucket name to sync from the URL endpoint for the flux configuration.
		bucket_name!: string

		// The name of a local secret on the Kubernetes cluster to use as the
		// authentication secret rather than the managed or user-provided configuration
		// secrets. It can contain only lowercase letters, numbers, and hyphens (-). It
		// must start and end with a lowercase letter or number.
		local_auth_reference?: string

		// The Base64-encoded secret key used to authenticate with the bucket source.
		secret_key_base64?: string

		// The interval at which to re-reconcile the cluster git repository source with the remote.
		sync_interval_in_seconds?: number

		// The maximum time to attempt to reconcile the cluster git repository source with the remote.
		timeout_in_seconds?: number

		// Whether to communicate with a bucket using TLS is enabled.
		tls_enabled?: bool

		// The URL to sync for the flux configuration S3 bucket. It must start with `http://` or `https://`.
		url!: string
	})

	#git_repository: close({
		// The Base64-encoded HTTPS certificate authority contents used to access git
		// private git repositories over HTTPS.
		https_ca_cert_base64?: string

		// The Base64-encoded HTTPS personal access token or password that will be used
		// to access the repository.
		https_key_base64?: string

		// The plaintext HTTPS username used to access private git repositories over HTTPS.
		https_user?: string

		// The name of a local secret on the Kubernetes cluster to use as the
		// authentication secret rather than the managed or user-provided configuration
		// secrets. It can contain only lowercase letters, numbers, and hyphens (-). It
		// must start and end with a lowercase letter or number.
		local_auth_reference?: string

		// The OIDC provider used for workload identity federation authentication against git repositories.
		provider?: string

		// The source reference type for the GitRepository object.
		reference_type!: string

		// The source reference value for the GitRepository object.
		reference_value!: string

		// The Base64-encoded known_hosts value containing public SSH keys required to
		// access private git repositories over SSH.
		ssh_known_hosts_base64?: string

		// The Base64-encoded SSH private key in PEM format.
		ssh_private_key_base64?: string

		// The interval at which to re-reconcile the cluster git repository source with the remote.
		sync_interval_in_seconds?: number

		// The maximum time to attempt to reconcile the cluster git repository source with the remote.
		timeout_in_seconds?: number

		// The URL to sync for the flux configuration git repository. It must start with
		// `http://`, `https://`, `git@` or `ssh://`.
		url!: string
	})

	#kustomizations: close({
		post_build?: matchN(1, [
			_#defs."/$defs/kustomizations/$defs/post_build",
			list.MaxItems(1) & [..._#defs."/$defs/kustomizations/$defs/post_build"],
		])

		// Other kustomizations that this kustomization depends on. This kustomization
		// will not reconcile until all dependencies have completed their
		// reconciliation.
		depends_on?: [...string]

		// Whether garbage collections of Kubernetes objects created by this kustomization is enabled.
		garbage_collection_enabled?: bool

		// The name of the kustomization.
		name!: string

		// The path in the source reference to reconcile on the cluster.
		path?: string

		// Whether re-creating Kubernetes resources on the cluster is enabled when
		// patching fails due to an immutable field change.
		recreating_enabled?: bool

		// The interval at which to re-reconcile the kustomization on the cluster in the
		// event of failure on reconciliation.
		retry_interval_in_seconds?: number

		// The interval at which to re-reconcile the kustomization on the cluster.
		sync_interval_in_seconds?: number

		// The maximum time to attempt to reconcile the kustomization on the cluster.
		timeout_in_seconds?: number

		// Whether to enable health check for all Kubernetes objects created by this Kustomization.
		wait?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/blob_storage/$defs/managed_identity": close({
		// The client ID for authenticating a Managed Identity.
		client_id!: string
	})

	_#defs: "/$defs/blob_storage/$defs/service_principal": close({
		// Base64-encoded certificate used to authenticate a Service Principal.
		client_certificate_base64?: string

		// The password for the certificate used to authenticate a Service Principal.
		client_certificate_password?: string

		// Whether to include x5c header in client claims when acquiring a token to
		// enable subject name / issuer based authentication for the client
		// certificate.
		client_certificate_send_chain?: bool

		// The client ID for authenticating a Service Principal.
		client_id!: string

		// The client secret for authenticating a Service Principal.
		client_secret?: string

		// The tenant ID for authenticating a Service Principal.
		tenant_id!: string
	})

	_#defs: "/$defs/kustomizations/$defs/post_build": close({
		substitute_from?: matchN(1, [
			_#defs."/$defs/kustomizations/$defs/post_build/$defs/substitute_from",
			[..._#defs."/$defs/kustomizations/$defs/post_build/$defs/substitute_from"],
		])

		// The key/value pairs holding the variables to be substituted in this Kustomization.
		substitute?: [string]: string
	})

	_#defs: "/$defs/kustomizations/$defs/post_build/$defs/substitute_from": close({
		// The source kind to hold the variables to be used in substitution.
		kind!: string

		// The name of the ConfigMap/Secret that holds the variables to be used in substitution.
		name!: string

		// Whether to proceed without ConfigMap/Secret if it is not present.
		optional?: bool
	})
}
