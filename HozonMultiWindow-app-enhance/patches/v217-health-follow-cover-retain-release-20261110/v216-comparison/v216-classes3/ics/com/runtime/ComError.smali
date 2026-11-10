.class public Lics/com/runtime/ComError;
.super Ljava/lang/Object;
.source "ComError.java"


# static fields
.field public static id:Ljava/lang/Long;

.field public static final kCommunicationLinkError:Lics/com/runtime/ErrorCode;

.field public static final kCommunicationStackError:Lics/com/runtime/ErrorCode;

.field public static final kCouldNotExecute:Lics/com/runtime/ErrorCode;

.field public static final kDeserializeError:Lics/com/runtime/ErrorCode;

.field public static final kErroneousFileHandle:Lics/com/runtime/ErrorCode;

.field public static final kEventGroupNull:Lics/com/runtime/ErrorCode;

.field public static final kFieldValueIsNotValid:Lics/com/runtime/ErrorCode;

.field public static final kGrantEnforcementError:Lics/com/runtime/ErrorCode;

.field public static final kIAMCommunicationTimeOut:Lics/com/runtime/ErrorCode;

.field public static final kIllegalUseOfAllocate:Lics/com/runtime/ErrorCode;

.field public static final kInstanceIDCouldNotBeResolved:Lics/com/runtime/ErrorCode;

.field public static final kInvalidMessage:Lics/com/runtime/ErrorCode;

.field public static final kMaxSampleCountNotRealizable:Lics/com/runtime/ErrorCode;

.field public static final kMaxSamplesExceeded:Lics/com/runtime/ErrorCode;

.field public static final kNetworkBindingFailure:Lics/com/runtime/ErrorCode;

.field public static final kNoClients:Lics/com/runtime/ErrorCode;

.field public static final kNotifySyncFailed:Lics/com/runtime/ErrorCode;

.field public static final kOfferServiceSyncFailed:Lics/com/runtime/ErrorCode;

.field public static final kPeerIsUnreachable:Lics/com/runtime/ErrorCode;

.field public static final kRegisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

.field public static final kSampleAllocationFailure:Lics/com/runtime/ErrorCode;

.field public static final kSerializeError:Lics/com/runtime/ErrorCode;

.field public static final kServiceNotAvailable:Lics/com/runtime/ErrorCode;

.field public static final kServiceNotOffered:Lics/com/runtime/ErrorCode;

.field public static final kSetHandlerNotSet:Lics/com/runtime/ErrorCode;

.field public static final kSomeipInitFailed:Lics/com/runtime/ErrorCode;

.field public static final kSomeipStartFailed:Lics/com/runtime/ErrorCode;

.field public static final kStopOfferServiceFailed:Lics/com/runtime/ErrorCode;

.field public static final kSubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

.field public static final kUnregisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

.field public static final kUnsetFailure:Lics/com/runtime/ErrorCode;

.field public static final kUnsubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

.field public static final kWrongMethodCallProcessingMode:Lics/com/runtime/ErrorCode;

.field public static final unKnown:Lics/com/runtime/ErrorCode;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide v0, -0x7fffffffffffed99L    # -2.3275E-320

    .line 34
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    .line 35
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x0

    .line 36
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "unKnown."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->unKnown:Lics/com/runtime/ErrorCode;

    .line 37
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x1

    .line 38
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Service is not available."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kServiceNotAvailable:Lics/com/runtime/ErrorCode;

    .line 39
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x2

    .line 40
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Application holds more SamplePtrs than commited in Subscribe()."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kMaxSamplesExceeded:Lics/com/runtime/ErrorCode;

    .line 41
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x3

    .line 42
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Local failure has been detected by the network binding."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kNetworkBindingFailure:Lics/com/runtime/ErrorCode;

    .line 43
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x4

    .line 44
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Request was refused by Grant enforcement layer."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kGrantEnforcementError:Lics/com/runtime/ErrorCode;

    .line 45
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x5

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "TLS handshake fail."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kPeerIsUnreachable:Lics/com/runtime/ErrorCode;

    .line 47
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x6

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Field Value is not valid."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kFieldValueIsNotValid:Lics/com/runtime/ErrorCode;

    .line 49
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/4 v1, 0x7

    .line 50
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "SetHandler has not been registered."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSetHandlerNotSet:Lics/com/runtime/ErrorCode;

    .line 51
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x8

    .line 52
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failure has been detected by unset operation."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kUnsetFailure:Lics/com/runtime/ErrorCode;

    .line 53
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x9

    .line 54
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Not Sufficient memory resources can be allocated."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSampleAllocationFailure:Lics/com/runtime/ErrorCode;

    .line 55
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xa

    .line 56
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "The allocation was illegally done via custom allocator (i.e., not via shared memory allocation)."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kIllegalUseOfAllocate:Lics/com/runtime/ErrorCode;

    .line 57
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xb

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Service not offered."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kServiceNotOffered:Lics/com/runtime/ErrorCode;

    .line 59
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xc

    .line 60
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Communication link is broken."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kCommunicationLinkError:Lics/com/runtime/ErrorCode;

    .line 61
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xd

    .line 62
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "No clients connected."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kNoClients:Lics/com/runtime/ErrorCode;

    .line 63
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xe

    .line 64
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Communication Stack Error, e.g. network stack, network binding, or communication framework reports an error."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kCommunicationStackError:Lics/com/runtime/ErrorCode;

    .line 65
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0xf

    .line 66
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "ResolveInstanceIDs() failed to resolve InstanceID from InstanceSpecifier, i.e. is not mapped correctly."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kInstanceIDCouldNotBeResolved:Lics/com/runtime/ErrorCode;

    .line 67
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x10

    .line 68
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Provided maxSampleCount not realizable."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kMaxSampleCountNotRealizable:Lics/com/runtime/ErrorCode;

    .line 69
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x11

    .line 70
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Wrong processing mode passed to constructor method call."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kWrongMethodCallProcessingMode:Lics/com/runtime/ErrorCode;

    .line 71
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x12

    .line 72
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "The FileHandle returned from FindServce is corrupt/service not available."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kErroneousFileHandle:Lics/com/runtime/ErrorCode;

    .line 73
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x13

    .line 74
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Command could not be executed in provided Execution Context."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kCouldNotExecute:Lics/com/runtime/ErrorCode;

    .line 75
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x65

    .line 76
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "IAM communication TimeOut."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kIAMCommunicationTimeOut:Lics/com/runtime/ErrorCode;

    .line 77
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x66

    .line 78
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Invalid Message."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kInvalidMessage:Lics/com/runtime/ErrorCode;

    .line 79
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x67

    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to subscribe event group."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

    .line 81
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x68

    .line 82
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to register message handler."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kRegisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

    .line 83
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x69

    .line 84
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to unsubscribe event group."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kUnsubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

    .line 85
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6a

    .line 86
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to unregister message handler."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kUnregisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

    .line 87
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6b

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to offer service."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kOfferServiceSyncFailed:Lics/com/runtime/ErrorCode;

    .line 89
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6c

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to stop offer service."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kStopOfferServiceFailed:Lics/com/runtime/ErrorCode;

    .line 91
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6d

    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to notify event."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kNotifySyncFailed:Lics/com/runtime/ErrorCode;

    .line 93
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6e

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to init someip."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSomeipInitFailed:Lics/com/runtime/ErrorCode;

    .line 95
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x6f

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to start someip."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSomeipStartFailed:Lics/com/runtime/ErrorCode;

    .line 97
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x70

    .line 98
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "The event group is null."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kEventGroupNull:Lics/com/runtime/ErrorCode;

    .line 99
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x71

    .line 100
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to serialize."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kSerializeError:Lics/com/runtime/ErrorCode;

    .line 101
    new-instance v0, Lics/com/runtime/ErrorCode;

    const/16 v1, 0x72

    .line 102
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lics/com/runtime/ComError;->id:Ljava/lang/Long;

    const-string v3, "Failed to deserialize."

    invoke-direct {v0, v1, v2, v3}, Lics/com/runtime/ErrorCode;-><init>(Ljava/lang/Object;Ljava/lang/Long;Ljava/lang/String;)V

    sput-object v0, Lics/com/runtime/ComError;->kDeserializeError:Lics/com/runtime/ErrorCode;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getErrorCode(I)Lics/com/runtime/ErrorCode;
    .registers 2

    .line 105
    sget-object v0, Lics/com/runtime/ComError;->unKnown:Lics/com/runtime/ErrorCode;

    packed-switch p0, :pswitch_data_74

    packed-switch p0, :pswitch_data_9e

    goto/16 :goto_73

    .line 204
    :pswitch_a
    sget-object v0, Lics/com/runtime/ComError;->kDeserializeError:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 201
    :pswitch_e
    sget-object v0, Lics/com/runtime/ComError;->kSerializeError:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 198
    :pswitch_12
    sget-object v0, Lics/com/runtime/ComError;->kEventGroupNull:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 195
    :pswitch_16
    sget-object v0, Lics/com/runtime/ComError;->kSomeipStartFailed:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 192
    :pswitch_1a
    sget-object v0, Lics/com/runtime/ComError;->kSomeipInitFailed:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 189
    :pswitch_1e
    sget-object v0, Lics/com/runtime/ComError;->kNotifySyncFailed:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 186
    :pswitch_22
    sget-object v0, Lics/com/runtime/ComError;->kStopOfferServiceFailed:Lics/com/runtime/ErrorCode;

    goto/16 :goto_73

    .line 183
    :pswitch_26
    sget-object v0, Lics/com/runtime/ComError;->kOfferServiceSyncFailed:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 180
    :pswitch_29
    sget-object v0, Lics/com/runtime/ComError;->kUnregisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 177
    :pswitch_2c
    sget-object v0, Lics/com/runtime/ComError;->kUnsubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 174
    :pswitch_2f
    sget-object v0, Lics/com/runtime/ComError;->kRegisterMessageHandlerSyncErr:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 171
    :pswitch_32
    sget-object v0, Lics/com/runtime/ComError;->kSubscribeEventgroupSyncErr:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 168
    :pswitch_35
    sget-object v0, Lics/com/runtime/ComError;->kInvalidMessage:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 165
    :pswitch_38
    sget-object v0, Lics/com/runtime/ComError;->kIAMCommunicationTimeOut:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 162
    :pswitch_3b
    sget-object v0, Lics/com/runtime/ComError;->kCouldNotExecute:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 159
    :pswitch_3e
    sget-object v0, Lics/com/runtime/ComError;->kErroneousFileHandle:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 156
    :pswitch_41
    sget-object v0, Lics/com/runtime/ComError;->kWrongMethodCallProcessingMode:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 153
    :pswitch_44
    sget-object v0, Lics/com/runtime/ComError;->kMaxSampleCountNotRealizable:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 150
    :pswitch_47
    sget-object v0, Lics/com/runtime/ComError;->kInstanceIDCouldNotBeResolved:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 147
    :pswitch_4a
    sget-object v0, Lics/com/runtime/ComError;->kCommunicationStackError:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 144
    :pswitch_4d
    sget-object v0, Lics/com/runtime/ComError;->kNoClients:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 141
    :pswitch_50
    sget-object v0, Lics/com/runtime/ComError;->kCommunicationLinkError:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 138
    :pswitch_53
    sget-object v0, Lics/com/runtime/ComError;->kServiceNotOffered:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 135
    :pswitch_56
    sget-object v0, Lics/com/runtime/ComError;->kIllegalUseOfAllocate:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 132
    :pswitch_59
    sget-object v0, Lics/com/runtime/ComError;->kSampleAllocationFailure:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 129
    :pswitch_5c
    sget-object v0, Lics/com/runtime/ComError;->kUnsetFailure:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 126
    :pswitch_5f
    sget-object v0, Lics/com/runtime/ComError;->kSetHandlerNotSet:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 123
    :pswitch_62
    sget-object v0, Lics/com/runtime/ComError;->kFieldValueIsNotValid:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 120
    :pswitch_65
    sget-object v0, Lics/com/runtime/ComError;->kPeerIsUnreachable:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 117
    :pswitch_68
    sget-object v0, Lics/com/runtime/ComError;->kGrantEnforcementError:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 114
    :pswitch_6b
    sget-object v0, Lics/com/runtime/ComError;->kNetworkBindingFailure:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 111
    :pswitch_6e
    sget-object v0, Lics/com/runtime/ComError;->kMaxSamplesExceeded:Lics/com/runtime/ErrorCode;

    goto :goto_73

    .line 108
    :pswitch_71
    sget-object v0, Lics/com/runtime/ComError;->kServiceNotAvailable:Lics/com/runtime/ErrorCode;

    :goto_73
    return-object v0

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x65
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_22
        :pswitch_1e
        :pswitch_1a
        :pswitch_16
        :pswitch_12
        :pswitch_e
        :pswitch_a
    .end packed-switch
.end method
