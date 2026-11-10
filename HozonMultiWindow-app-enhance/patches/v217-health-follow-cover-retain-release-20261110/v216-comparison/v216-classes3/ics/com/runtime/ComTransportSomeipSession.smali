.class public Lics/com/runtime/ComTransportSomeipSession;
.super Lics/com/runtime/ComTransportSession;
.source "ComTransportSomeipSession.java"


# instance fields
.field private e2eResult:I

.field private e2eSeqId:I

.field private m_someipBindingSession:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

.field private sessionId:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Lics/com/runtime/ComTransportSession;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipSession;->m_someipBindingSession:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    return-void
.end method

.method public constructor <init>(Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;)V
    .registers 3

    .line 13
    invoke-direct {p0}, Lics/com/runtime/ComTransportSession;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lics/com/runtime/ComTransportSomeipSession;->m_someipBindingSession:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    .line 14
    iput-object p1, p0, Lics/com/runtime/ComTransportSomeipSession;->m_someipBindingSession:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    .line 15
    iget-object p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    iget-short p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    iput p1, p0, Lics/com/runtime/ComTransportSomeipSession;->sessionId:I

    return-void
.end method


# virtual methods
.method public getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;
    .registers 2

    .line 19
    iget-object v0, p0, Lics/com/runtime/ComTransportSomeipSession;->m_someipBindingSession:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    return-object v0
.end method

.method public match(Lics/com/runtime/ComTransportSession;)Z
    .registers 3

    .line 23
    check-cast p1, Lics/com/runtime/ComTransportSomeipSession;

    .line 24
    invoke-virtual {p1}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 25
    invoke-virtual {p0}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 26
    invoke-virtual {p1}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object p1

    iget-object p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    iget-short p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    invoke-virtual {p0}, Lics/com/runtime/ComTransportSomeipSession;->getSomeipBindingSession()Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    move-result-object v0

    iget-object v0, v0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    iget-short v0, v0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    if-ne p1, v0, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1
.end method
