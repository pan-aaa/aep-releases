.class public Lap_datatype_package/ics/si_premservice/v0/si_premservice_manifest;
.super Ljava/lang/Object;
.source "si_premservice_manifest.java"


# direct methods
.method public static OnInit()V
    .locals 5

    .line 40
    new-instance v0, Lics/com/runtime/ComTransportManifest;

    invoke-direct {v0}, Lics/com/runtime/ComTransportManifest;-><init>()V

    const-string v1, "si_premservice_0_0"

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

    const-string v3, "RoadProfile_Field"

    const-string v4, "VehLocationStat_Field"

    .line 45
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lics/com/runtime/ComTransportManifest;->fields:[Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/String;

    .line 46
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->methods:[Ljava/lang/String;

    const-string v2, "isomeip"

    .line 47
    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->bindingName:Ljava/lang/String;

    const-string v2, "{\n    \"services\" :\n    [\n        {\n            \"short_name\" : \"si_premservice_0_0\",\n            \"service\" : 1541,\n            \"major_version\" : 1,\n            \"minor_version\" : 0,\n            \"events\":\n            [\n                {\n                    \"short_name\" : \"RoadProfile_Field.onChange_RoadProfile_Field\",\n                    \"event\" : 258,\n                    \"serializer\" : \"SOMEIP\",\n                    \"communication_type\" : \"UDP\"\n                },\n                {\n                    \"short_name\" : \"VehLocationStat_Field.onChange_VehLocationStat_Field\",\n                    \"event\" : 257,\n                    \"serializer\" : \"SOMEIP\",\n                    \"communication_type\" : \"UDP\"\n                }\n            ],\n            \"fields\":\n            [\n                {\n                    \"short_name\" : \"RoadProfile_Field\",\n                    \"notifier\" : 258\n                },\n                {\n                    \"short_name\" : \"VehLocationStat_Field\",\n                    \"notifier\" : 257\n                }\n            ],\n            \"methods\":\n            [\n            ],\n            \"eventgroups\":\n            [\n                {\n                    \"short_name\" : \"RoadProfile_EG\",\n                    \"eventgroup\" : 4354,\n                    \"events\" : [258]\n                },\n                {\n                    \"short_name\" : \"VehLocationStat_EG\",\n                    \"eventgroup\" : 4353,\n                    \"events\" : [257]\n                }\n            ]\n        }\n    ],\n    \"provided_instances\" :\n    [\n        {\n            \"service\" : 1541,\n            \"major_version\" : 1,\n            \"short_name\" : \"PSI_PREMService_EEI_CDCS_Andr\",\n            \"instance\" : 1,\n            \"udp_port\" : 31301,\n            \"tcp_port\" : 0,\n            \"tcp_reuse\" : false,\n            \"udp_reuse\" : false,\n            \"method_attribute\" :\n            [\n            ],\n            \"event_attribute\" :\n            [\n            ],\n            \"offer_time_reference\" : \"ServerSd_PSI_PREMService_EEI_CDCS_Andr\",\n            \"ethernet_reference\" : \"NE_EthernetECUInterface63\",\n            \"tcp_tls_flag\" : false,\n            \"udp_tls_flag\" : false,\n            \"provided_eventgroups\" :\n            [\n                {\n                    \"eventgroup\" : 4354,\n                    \"threshold\" : 0\n                },\n                {\n                    \"eventgroup\" : 4353,\n                    \"threshold\" : 0,\n                    \"subscribe_time_reference\" : \"ServerEgSd_SomeIpVehLocationStat_EG\"\n                }\n            ]\n        }\n    ],\n    \"required_instances\" :\n    [\n    ],\n    \"sd_server_offer_times\" :\n    [\n        {\n            \"sd_time_name\" : \"ServerSd_PSI_PREMService_EEI_CDCS_Andr\",\n            \"initial_delay_min\" : 10,\n            \"initial_delay_max\" : 50,\n            \"repetitions_base_delay\" : 50,\n            \"repetitions_max\" : 3,\n            \"ttl\" : 3,\n            \"cyclic_offer_delay\" : 1000,\n            \"request_response_delay_min\" : 10,\n            \"request_response_delay_max\" : 50\n        }\n    ],\n    \"sd_client_find_times\" :\n    [\n    ],\n    \"sd_client_subscribe_times\" :\n    [\n    ],\n    \"sd_server_subscribe_times\" :\n    [\n        {\n            \"sd_time_name\" : \"ServerEgSd_SomeIpVehLocationStat_EG\",\n            \"initial_delay_min\" : 10,\n            \"initial_delay_max\" : 50\n        }\n    ],\n    \"network_endpoints\" :\n    [\n        {\n            \"network_id\" : \"NE_EthernetECUInterface63\",\n            \"ip_addr\" : \"172.16.1.60\",\n            \"ip_addr_type\" : 4,\n            \"subnet_mask\" : \"255.255.0.0\",\n            \"multicast_ip_addr\" : \"239.127.3.1\",\n            \"multicast_port\" : 30490\n        }\n      ]\n  }"

    .line 179
    invoke-static {v2}, Lcom/hozonauto/soa/plugin/ManifestConfig;->update(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lics/com/runtime/ComTransportManifest;->deploymentManifest:Ljava/lang/String;

    .line 181
    invoke-static {}, Lics/com/runtime/ComTransportManager;->instance()Lics/com/runtime/ComTransportManager;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Lics/com/runtime/ComTransportManager;->loadManifest(Ljava/lang/String;Lics/com/runtime/ComTransportManifest;)V

    return-void
.end method
