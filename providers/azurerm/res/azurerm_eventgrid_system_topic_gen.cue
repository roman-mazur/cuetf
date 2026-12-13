package res

import "list"

azurerm_eventgrid_system_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_system_topic")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Metric Resource ID of the Event Grid System Topic.
		metric_resource_id?: string

		// The name which should be used for this Event Grid System Topic.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of the Event Grid System Topic ARM Source.
		source_resource_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Topic Type of the Event Grid System Topic. The topic type is validated by
		// Azure and there may be additional topic types beyond the following:
		// `Microsoft.AppConfiguration.ConfigurationStores`,
		// `Microsoft.Communication.CommunicationServices`,
		// `Microsoft.ContainerRegistry.Registries`, `Microsoft.Devices.IoTHubs`,
		// `Microsoft.EventGrid.Domains`, `Microsoft.EventGrid.Topics`,
		// `Microsoft.Eventhub.Namespaces`, `Microsoft.KeyVault.vaults`,
		// `Microsoft.MachineLearningServices.Workspaces`, `Microsoft.Maps.Accounts`,
		// `Microsoft.Media.MediaServices`, `Microsoft.Resources.ResourceGroups`,
		// `Microsoft.Resources.Subscriptions`, `Microsoft.ServiceBus.Namespaces`,
		// `Microsoft.SignalRService.SignalR`, `Microsoft.Storage.StorageAccounts`,
		// `Microsoft.Web.ServerFarms` and `Microsoft.Web.Sites`.
		topic_type!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
