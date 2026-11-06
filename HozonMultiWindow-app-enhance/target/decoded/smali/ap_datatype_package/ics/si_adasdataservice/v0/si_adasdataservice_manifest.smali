.class public Lap_datatype_package/ics/si_adasdataservice/v0/si_adasdataservice_manifest;
.super Ljava/lang/Object;
.source "si_adasdataservice_manifest.java"


# direct methods
.method public static OnInit()V
    .locals 4

    .line 40
    new-instance v0, Lics/com/runtime/ComTransportManifest;

    invoke-direct {v0}, Lics/com/runtime/ComTransportManifest;-><init>()V

    const-string v1, "si_adasdataservice_0_0"

    .line 41
    iput-object v1, v0, Lics/com/runtime/ComTransportManifest;->serviceInfo:Ljava/lang/String;

    const-string v2, ""

    .line 42
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->e2eManifest:Ljava/lang/String;

    .line 43
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->permissionManifest:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/String;

    .line 44
    iput-object v3, v0, Lics/com/runtime/ComTransportManifest;->events:[Ljava/lang/String;

    const-string v3, "ADASdataProperties_Field"

    .line 45
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/String;

    .line 46
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    const-string v2, "isomeip"

    .line 47
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->bindingName:Ljava/lang/String;

    const-string v2, "{\n    \"services\" :\n    [\n        {\n            \"short_name\" : \"si_adasdataservice_0_0\",\n            \"service\" : 1027,\n            \"major_version\" : 1,\n            \"minor_version\" : 0,\n            \"events\":\n            [\n                {\n                    \"short_name\" : \"ADASdataProperties_Field.onChange_ADASdataProperties_Field\",\n                    \"event\" : 257,\n                    \"serializer\" : \"SOMEIP\",\n                    \"communication_type\" : \"TCP\"\n                }\n            ],\n            \"fields\":\n            [\n                {\n                    \"short_name\" : \"ADASdataProperties_Field\",\n                    \"notifier\" : 257,\n                    \"getter\" : 513\n                }\n            ],\n            \"methods\":\n            [\n                {\n                    \"short_name\": \"ADASdataProperties_Field.get_ADASdataProperties_Field\",\n                    \"method\": 513,\n                    \"fire_and_forget\" : false,\n                    \"communication_type\" : \"TCP\"\n                }\n            ],\n            \"eventgroups\":\n            [\n                {\n                    \"short_name\" : \"ADASdataProperties_EG\",\n                    \"eventgroup\" : 4353,\n                    \"events\" : [257]\n                }\n            ]\n        }\n    ],\n    \"provided_instances\" :\n    [\n    ],\n    \"required_instances\" :\n    [\n        {\n            \"service\" : 1027,\n            \"major_version\" : 1,\n            \"short_name\" : \"CSI_ADASdataService_EEI_CDCS_Andr\",\n            \"instance\" : 1,\n            \"udp_port\" : 0,\n            \"tcp_port\" : 31001,\n            \"tcp_reuse\" : false,\n            \"udp_reuse\" : false,\n            \"method_attribute\" :\n            [\n            ],\n            \"find_time_reference\" : \"ClientSd_CSI_ADASdataService_EEI_CDCS_Andr\",\n            \"ethernet_reference\" :  \"NE_EthernetECUInterface63\",\n            \"tcp_tls_flag\" : false,\n            \"udp_tls_flag\" : false,\n            \"required_eventgroups\" :\n            [\n                {\n                    \"eventgroup\" : 4353,\n                    \"subscribe_time_reference\" : \"ClientEgSd_SomeIpADASdataProperties_EG\"\n                }\n            ]\n        }\n    ],\n    \"sd_server_offer_times\" :\n    [\n    ],\n    \"sd_client_find_times\" :\n    [\n        {\n            \"sd_time_name\" : \"ClientSd_CSI_ADASdataService_EEI_CDCS_Andr\",\n            \"initial_delay_min\" : 10,\n            \"initial_delay_max\" : 50,\n            \"repetitions_base_delay\" : 50,\n            \"repetitions_max\" : 3,\n            \"ttl\" : 3\n        }\n    ],\n    \"sd_client_subscribe_times\" :\n    [\n        {\n            \"sd_time_name\" : \"ClientEgSd_SomeIpADASdataProperties_EG\",\n            \"initial_delay_min\" : 10,\n            \"initial_delay_max\" : 50,\n            \"subscribe_ttl\" : 3\n        }\n    ],\n    \"sd_server_subscribe_times\" :\n    [\n    ],\n    \"network_endpoints\" :\n    [\n        {\n            \"network_id\" : \"NE_EthernetECUInterface63\",\n            \"ip_addr\" : \"172.16.1.60\",\n            \"ip_addr_type\" : 4,\n            \"subnet_mask\" : \"255.255.0.0\",\n            \"multicast_ip_addr\" : \"239.127.3.1\",\n            \"multicast_port\" : 30490\n        }\n      ]\n  }"

    .line 161
    invoke-static {v2}, Lcom/hozonauto/soa/plugin/ManifestConfig;->update(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->deploymentManifest:Ljava/lang/String;

    .line 163
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lics/com/runtime/ComTransportManager;->loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V

    return-void
.end method
