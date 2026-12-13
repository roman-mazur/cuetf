package res

import "list"

azurerm_spring_cloud_customized_accelerator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_customized_accelerator")
	close({
		git_repository!: matchN(1, [#git_repository, list.MaxItems(1) & list.MinItems(1) & [...#git_repository]])
		timeouts?:       #timeouts

		// A list of accelerator tags.
		accelerator_tags?: [...string]

		// The type of the Spring Cloud Customized Accelerator.
		accelerator_type?: string

		// The description of the Spring Cloud Customized Accelerator.
		description?: string

		// The display name of the Spring Cloud Customized Accelerator.
		display_name?: string

		// The icon URL of the Spring Cloud Customized Accelerator.
		icon_url?: string
		id?:       string

		// The name which should be used for this Spring Cloud Customized Accelerator.
		name!: string

		// The ID of the Spring Cloud Accelerator.
		spring_cloud_accelerator_id!: string
	})

	#git_repository: close({
		basic_auth?: matchN(1, [
			_#defs."/$defs/git_repository/$defs/basic_auth",
			list.MaxItems(1) & [..._#defs."/$defs/git_repository/$defs/basic_auth"],
		])
		ssh_auth?: matchN(1, [
			_#defs."/$defs/git_repository/$defs/ssh_auth",
			list.MaxItems(1) & [..._#defs."/$defs/git_repository/$defs/ssh_auth"],
		])

		// The Git repository branch to be used.
		branch?: string

		// The ID of the CA Spring Cloud Certificate for HTTPS URL of Git repository.
		ca_certificate_id?: string

		// The Git repository commit to be used.
		commit?: string

		// The Git repository tag to be used.
		git_tag?: string

		// The interval for checking for updates to Git or image repository.
		interval_in_seconds?: number

		// The path under the git repository to be treated as the root directory of the
		// accelerator or the fragment (depending on `accelerator_type`).
		path?: string

		// The Git repository URL for the accelerator.
		url!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/git_repository/$defs/basic_auth": close({
		// The password of git repository basic auth.
		password!: string

		// The username of git repository basic auth.
		username!: string
	})

	_#defs: "/$defs/git_repository/$defs/ssh_auth": close({
		// The Public SSH Key of git repository basic auth.
		host_key?: string

		// The SSH Key algorithm of git repository basic auth.
		host_key_algorithm?: string

		// The Private SSH Key of git repository basic auth.
		private_key!: string
	})
}
