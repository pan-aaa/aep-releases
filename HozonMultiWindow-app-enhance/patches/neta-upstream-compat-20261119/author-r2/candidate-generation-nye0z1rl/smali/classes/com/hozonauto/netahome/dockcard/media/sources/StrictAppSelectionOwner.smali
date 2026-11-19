.class final Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;
.super Ljava/lang/Object;
.source "StrictAppSelectionOwner.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;,
        Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;
    }
.end annotation


# static fields
.field static final APP_IDENTITY:I = 0xe

.field static final APP_VERSION:I = 0xf

.field static final ATTACH:I = 0x0

.field static final BEGIN_ROUTE:I = 0x32

.field static final CONTEXT:I = 0x2d

.field static final CONTROLLER_PACKAGE:I = 0xd

.field static final DIRECTORY:I = 0x35

.field static final ENTRY:I = 0x7

.field static final EPOCH:I = 0x8

.field static final EXHAUSTED:I = 0x2

.field static final EXTERNAL:I = 0x2e

.field static final FINAL_LEASE:I = 0x1c

.field static final FINAL_STAMP:I = 0x1b

.field static final FINAL_TICKET:I = 0x1a

.field static final GETTER_RESULT:I = 0x13

.field static final GETTER_TYPE:I = 0x12

.field static final HOLDER:I = 0x9

.field static final HOST_IDENTITY:I = 0xc

.field static final HOST_MISSING:I = 0x30

.field static final INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

.field static final ISSUED:I = 0x21

.field static final LEASE:I = 0xa

.field static final LINKAGE:I = 0x20

.field static final MEMBER_PRESERVED:I = 0x29

.field static final MEMBER_PROOF:I = 0x28

.field static final MEMBER_REMOVED:I = 0x27

.field static final NOTIFYING:I = 0x1

.field static final OBSERVATION_LIFECYCLE:I = 0x34

.field static final PACKAGE_MISSING:I = 0x1e

.field static final PACKAGE_RETIRED:I = 0x25

.field static final PACKAGE_UNRELATED:I = 0x26

.field static final PERMISSION:I = 0x10

.field static final PROCESS_USER:I = 0xb

.field static final READ_FAILED:I = 0x1f

.field static final RECONNECT:I = 0x2b

.field static final REENTERED:I = 0x3

.field static final REFLECTION:I = 0x1d

.field static final REPLACED:I = 0x23

.field static final REVOKED:I = 0x22

.field static final ROUTE_CLOSED:I = 0x24

.field static final RUNTIME_LIFECYCLE:I = 0x33

.field static final RUNTIME_MEMBERSHIP:I = 0x5

.field static final RUNTIME_ROUTE:I = 0x4

.field static final SELECTION:I = 0x2a

.field static final STAMP:I = 0x2f

.field static final SUBSCRIBER_FAILED:I = 0x31

.field static final SYSTEM_BOUND:I = 0x16

.field static final SYSTEM_MISSING:I = 0x19

.field static final SYSTEM_PACKAGE:I = 0x18

.field static final SYSTEM_ROW:I = 0x17

.field static final SYSTEM_UNAVAILABLE:I = 0x15

.field static final TICKET:I = 0x6

.field static final TOKEN_MISSING:I = 0x11

.field static final TOKEN_USER:I = 0x14


# instance fields
.field private exhausted:Z

.field private notifying:I

.field private pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field private pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

.field private revision:J

.field private final subscribers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 21
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    .line 71
    return-void
.end method

.method static begin(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J
    .registers 11

    .line 140
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 141
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    const/16 v1, 0x23

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    move-result-wide v3

    .line 142
    const/16 v2, 0x2f

    move-wide v4, v3

    const/4 v3, 0x0

    move-object v6, p1

    move-object v7, p2

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 143
    move-wide v3, v4

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->exhausted:Z

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_23

    const/4 v2, 0x2

    move-object v5, p0

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-wide v0

    .line 144
    :cond_23
    move-object v5, p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    if-eqz p0, :cond_2f

    const/4 v2, 0x1

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-wide v0

    .line 145
    :cond_2f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-wide p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_3c

    const/4 v2, 0x3

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-wide v0

    .line 146
    :cond_3c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 147
    return-wide v3
.end method

.method static beginRejected(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J
    .registers 9

    .line 111
    const/16 v0, 0x32

    const-wide/16 v1, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private canCommit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 6

    .line 253
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1e

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->exhausted:Z

    if-nez v0, :cond_1e

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    if-nez v0, :cond_1e

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne p1, p3, :cond_1e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    if-nez p1, :cond_1e

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p1, 0x0

    :goto_1f
    return p1
.end method

.method static commit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;)V
    .registers 25

    .line 182
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 183
    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v9, p7

    move-object/from16 v7, p10

    move-object/from16 v8, p11

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->precondition(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;)I

    move-result v0

    .line 184
    if-ltz v0, :cond_21

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 186
    :cond_21
    :try_start_21
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v6

    .line 187
    const v0, 0x186a0

    div-int v1, v6, v0

    .line 188
    if-eqz v1, :cond_30

    const/16 v2, 0xa

    if-ne v1, v2, :cond_36

    :cond_30
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    if-eq v2, v6, :cond_42

    :cond_36
    const/16 v0, 0xb

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 189
    :cond_42
    invoke-virtual {v4}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 190
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-virtual {v3, v7, v8}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 191
    if-eqz v2, :cond_254

    if-nez v3, :cond_59

    goto/16 :goto_254

    .line 192
    :cond_59
    iget v7, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v7, v6, :cond_248

    iget v7, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v7, v6, :cond_248

    .line 193
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_248

    .line 194
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7b

    goto/16 :goto_248

    .line 195
    :cond_7b
    if-eqz p6, :cond_23c

    iget-object v2, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual/range {p6 .. p6}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8b

    goto/16 :goto_23c

    .line 196
    :cond_8b
    invoke-static {v4, v5, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9d

    const/16 v0, 0xe

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 197
    :cond_9d
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-wide v2, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v2, v2, p8

    if-eqz v2, :cond_b9

    const/16 v0, 0xf

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 198
    :cond_b9
    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v4, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_cd

    const/16 v0, 0x10

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 199
    :cond_cd
    invoke-virtual/range {p6 .. p6}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    .line 200
    if-nez v2, :cond_df

    const/16 v0, 0x11

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    :try_end_de
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_21 .. :try_end_de} :catch_27a
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_de} :catch_26d
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_de} :catch_260

    return-void

    .line 204
    :cond_df
    :try_start_df
    const-class v3, Landroid/media/session/MediaSession$Token;

    const-string v7, "getUid"

    new-array v10, v8, [Ljava/lang/Class;

    invoke-virtual {v3, v7, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 205
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v7

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v7, v10, :cond_fd

    const/16 v0, 0x12

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 206
    :cond_fd
    new-array v7, v8, [Ljava/lang/Object;

    invoke-virtual {v3, v2, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_103
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_df .. :try_end_103} :catch_22f
    .catch Ljava/lang/SecurityException; {:try_start_df .. :try_end_103} :catch_22d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_df .. :try_end_103} :catch_27a
    .catch Ljava/lang/RuntimeException; {:try_start_df .. :try_end_103} :catch_26d
    .catch Ljava/lang/LinkageError; {:try_start_df .. :try_end_103} :catch_260

    .line 209
    nop

    .line 210
    :try_start_104
    instance-of v7, v3, Ljava/lang/Integer;

    if-nez v7, :cond_114

    const/16 v0, 0x13

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 211
    :cond_114
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 212
    if-ltz v7, :cond_221

    if-ne v7, v9, :cond_221

    div-int v0, v7, v0

    if-eq v0, v1, :cond_124

    goto/16 :goto_221

    .line 213
    :cond_124
    const-string v0, "media_session"

    invoke-virtual {v4, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 214
    const/4 v11, 0x0

    if-nez v0, :cond_131

    move-object v0, v11

    goto :goto_135

    :cond_131
    invoke-virtual {v0, v11}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 215
    :goto_135
    if-nez v0, :cond_143

    const/16 v0, 0x15

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 216
    :cond_143
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x40

    if-le v1, v3, :cond_157

    const/16 v0, 0x16

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 217
    :cond_157
    nop

    .line 218
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_1a2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 219
    if-eqz v1, :cond_196

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    if-nez v4, :cond_172

    goto :goto_196

    .line 220
    :cond_172
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_195

    .line 221
    iget-object v4, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_194

    const/16 v0, 0x18

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 222
    :cond_194
    move v8, v3

    .line 224
    :cond_195
    goto :goto_15c

    .line 219
    :cond_196
    :goto_196
    const/16 v0, 0x17

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 225
    :cond_1a2
    if-nez v8, :cond_1b0

    const/16 v0, 0x19

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 226
    :cond_1b0
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->canCommit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result v0

    if-nez v0, :cond_1c4

    const/16 v0, 0x1a

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 227
    :cond_1c4
    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_1d6

    const/16 v0, 0x1b

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 228
    :cond_1d6
    move-object/from16 v5, p10

    invoke-static {v5, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_215

    iget-object v0, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v8, p11

    if-eq v0, v8, :cond_1e9

    goto :goto_215

    .line 229
    :cond_1e9
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    const/4 v10, 0x0

    move-object v1, v5

    move-object v5, v2

    move-object v2, v1

    move-object v3, p2

    move-object/from16 v4, p5

    move-object v1, v8

    move-wide v8, p0

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;-><init>(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaSession$Token;IIJLcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$1;)V

    iput-object v0, v12, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 230
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iput-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 231
    const/16 v0, 0x31

    const/16 v1, 0x21

    move-wide v2, p0

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto/16 :goto_286

    .line 228
    :cond_215
    :goto_215
    const/16 v0, 0x1c

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 212
    :cond_221
    :goto_221
    const/16 v0, 0x14

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 207
    :catch_22d
    move-exception v0

    goto :goto_230

    :catch_22f
    move-exception v0

    .line 208
    :goto_230
    const/16 v0, 0x1d

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 195
    :cond_23c
    :goto_23c
    const/16 v0, 0xd

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 194
    :cond_248
    :goto_248
    const/16 v0, 0xc

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 191
    :cond_254
    :goto_254
    const/16 v0, 0x30

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    :try_end_25f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_104 .. :try_end_25f} :catch_27a
    .catch Ljava/lang/RuntimeException; {:try_start_104 .. :try_end_25f} :catch_26d
    .catch Ljava/lang/LinkageError; {:try_start_104 .. :try_end_25f} :catch_260

    return-void

    .line 236
    :catch_260
    move-exception v0

    .line 237
    const/16 v0, 0x20

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_287

    .line 234
    :catch_26d
    move-exception v0

    .line 235
    const/16 v0, 0x1f

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_286

    .line 232
    :catch_27a
    move-exception v0

    .line 233
    const/16 v0, 0x1e

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    move-object/from16 v5, p10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 238
    :goto_286
    nop

    .line 239
    :goto_287
    return-void
.end method

.method private invalidate(I)J
    .registers 13

    .line 115
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 116
    if-nez v0, :cond_7

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    goto :goto_9

    :cond_7
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 117
    :goto_9
    if-nez v0, :cond_e

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_10

    :cond_e
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    :goto_10
    move-object v8, v2

    .line 118
    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_1a

    const-wide/16 v2, 0x0

    goto :goto_1f

    :cond_1a
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    goto :goto_1f

    :cond_1d
    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->revision:J

    :goto_1f
    move-wide v5, v2

    .line 119
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 120
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    const-wide v9, 0x7fffffffffffffffL

    cmp-long v0, v2, v9

    const/4 v2, 0x1

    if-nez v0, :cond_38

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->exhausted:Z

    goto :goto_3f

    :cond_38
    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    const-wide/16 v9, 0x1

    add-long/2addr v3, v9

    iput-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    .line 121
    :goto_3f
    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    .line 123
    nop

    .line 124
    if-nez v1, :cond_48

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    :cond_48
    move-object v7, v1

    .line 123
    const/16 v3, 0x32

    move v4, p1

    invoke-static/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 125
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 126
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    .line 127
    :try_start_5b
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifyOne(Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;)V
    :try_end_6e
    .catchall {:try_start_5b .. :try_end_6e} :catchall_75

    goto :goto_5f

    .line 128
    :cond_6f
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    .line 129
    return-wide v9

    .line 128
    :catchall_75
    move-exception v0

    move-object p1, v0

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    throw p1
.end method

.method private static localMain()V
    .registers 2

    .line 256
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 257
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-ne v0, v1, :cond_e

    .line 258
    return-void

    .line 257
    :cond_e
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Local owner only"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 26

    .line 100
    move-object/from16 v2, p4

    move-object/from16 v0, p5

    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    :try_start_8
    iget v4, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-nez v4, :cond_d

    goto :goto_24

    :cond_d
    const-string v4, "app:com.tencent.qqmusiccar"

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    move v11, v1

    goto :goto_25

    :cond_19
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v4

    if-eqz v4, :cond_21

    const/4 v4, 0x2

    goto :goto_22

    :cond_21
    const/4 v4, 0x3

    :goto_22
    move v11, v4

    goto :goto_25

    :cond_24
    :goto_24
    move v11, v3

    .line 101
    :goto_25
    const-wide/16 v4, 0x0

    if-nez v0, :cond_2b

    move-wide v6, v4

    goto :goto_2d

    :cond_2b
    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->desktopEpoch:J

    .line 102
    :goto_2d
    if-nez v0, :cond_31

    move-wide v8, v4

    goto :goto_33

    :cond_31
    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    :goto_33
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revision:J

    move-wide/from16 v14, p2

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    if-eqz v0, :cond_48

    move v0, v3

    move-wide/from16 v16, v12

    move v12, v1

    goto :goto_4c

    :cond_48
    move v0, v3

    move-wide/from16 v16, v12

    move v12, v0

    :goto_4c
    move-wide/from16 v18, v8

    move-wide v9, v4

    move-wide v3, v6

    move-wide/from16 v5, v18

    move-wide/from16 v7, v16

    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v13, v13, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v13, :cond_5c

    move v13, v1

    goto :goto_5d

    :cond_5c
    move v13, v0

    .line 101
    :goto_5d
    move/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {v0 .. v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->strictOwner(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJJIZZ)V
    :try_end_64
    .catchall {:try_start_8 .. :try_end_64} :catchall_65

    goto :goto_66

    .line 104
    :catchall_65
    move-exception v0

    :goto_66
    nop

    .line 105
    return-void
.end method

.method static membershipChanged(Ljava/util/Set;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 167
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 168
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 169
    if-nez v0, :cond_e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    goto :goto_10

    :cond_e
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 170
    :goto_10
    if-nez v0, :cond_17

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_19

    :cond_17
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    :goto_19
    move-object v8, v2

    .line 171
    if-nez v0, :cond_21

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    goto :goto_23

    :cond_21
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 172
    :goto_23
    if-nez v1, :cond_29

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    :cond_29
    move-object v7, v1

    .line 173
    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    const/16 v0, 0x27

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    goto :goto_53

    .line 174
    :cond_3a
    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictMembershipSensitive()Z

    move-result p0

    if-eqz p0, :cond_4a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    const/16 v0, 0x28

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    goto :goto_53

    .line 175
    :cond_4a
    const/16 v4, 0x29

    const-wide/16 v5, 0x0

    const/16 v3, 0x33

    invoke-static/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 176
    :goto_53
    return-void
.end method

.method private notifyOne(Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;)V
    .registers 8

    .line 132
    iget-boolean v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->active:Z

    if-nez v0, :cond_5

    return-void

    .line 133
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->active:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 134
    :try_start_d
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->listener:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    invoke-interface {p1}, Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;->invalidated()V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_12} :catch_13

    .line 137
    goto :goto_22

    .line 135
    :catch_13
    move-exception v0

    .line 136
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v0, 0x33

    const/16 v1, 0x31

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 138
    :goto_22
    return-void
.end method

.method static packageChanged(Ljava/lang/String;)V
    .registers 9

    .line 156
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 157
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 158
    if-nez v0, :cond_e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    goto :goto_10

    :cond_e
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 159
    :goto_10
    if-nez v0, :cond_17

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pendingCard:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_19

    :cond_17
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    :goto_19
    move-object v7, v0

    .line 160
    if-nez v1, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    :cond_20
    move-object v6, v1

    .line 161
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    const/16 v0, 0x25

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    goto :goto_48

    .line 163
    :cond_3f
    const/16 v3, 0x26

    const-wide/16 v4, 0x0

    const/16 v2, 0x33

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 164
    :goto_48
    return-void
.end method

.method private static precondition(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;)I
    .registers 9

    .line 242
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    invoke-direct {v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->canCommit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x6

    return p0

    .line 243
    :cond_a
    if-nez p3, :cond_f

    const/16 p0, 0x2d

    return p0

    .line 244
    :cond_f
    if-nez p4, :cond_13

    const/4 p0, 0x7

    return p0

    .line 245
    :cond_13
    invoke-virtual {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_1c

    const/16 p0, 0x2e

    return p0

    .line 246
    :cond_1c
    if-eqz p5, :cond_5b

    iget-object p0, p4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    iget-object p1, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_2f

    goto :goto_5b

    .line 247
    :cond_2f
    iget-wide p0, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-lez p0, :cond_58

    iget-wide p0, p5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    cmp-long p0, p0, p2

    if-gtz p0, :cond_3e

    goto :goto_58

    .line 248
    :cond_3e
    if-nez p7, :cond_43

    const/16 p0, 0x9

    return p0

    .line 249
    :cond_43
    const/4 p0, 0x1

    invoke-static {p6, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p0

    if-eqz p0, :cond_55

    iget-object p0, p6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eq p0, p7, :cond_53

    goto :goto_55

    .line 250
    :cond_53
    const/4 p0, -0x1

    return p0

    .line 249
    :cond_55
    :goto_55
    const/16 p0, 0xa

    return p0

    .line 247
    :cond_58
    :goto_58
    const/16 p0, 0x8

    return p0

    .line 246
    :cond_5b
    :goto_5b
    const/16 p0, 0x2f

    return p0
.end method

.method static rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 6

    .line 108
    move-wide p2, p1

    move p1, p0

    const/16 p0, 0x30

    invoke-static/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->log(IIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 109
    return-void
.end method

.method static revoke(I)V
    .registers 2

    .line 113
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    return-void
.end method

.method static revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V
    .registers 3

    .line 150
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 151
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 152
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eq v1, p0, :cond_13

    if-eqz v0, :cond_1a

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_1a

    :cond_13
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    const/16 v0, 0x24

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->invalidate(I)J

    .line 153
    :cond_1a
    return-void
.end method


# virtual methods
.method public current()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;
    .registers 3

    .line 75
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 76
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->record:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;

    .line 77
    if-eqz v0, :cond_13

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_10

    goto :goto_13

    :cond_10
    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Record;->qq:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x0

    :goto_14
    return-object v0
.end method

.method public register(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V
    .registers 5

    .line 81
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 82
    if-eqz p1, :cond_38

    .line 83
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->active:Z

    if-eqz v2, :cond_b

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->listener:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    if-ne v1, p1, :cond_b

    return-void

    .line 84
    :cond_20
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;-><init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V

    .line 85
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->current()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Selection;

    move-result-object p1

    if-eqz p1, :cond_34

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifying:I

    if-eqz p1, :cond_37

    :cond_34
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->notifyOne(Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;)V

    .line 87
    :cond_37
    return-void

    .line 82
    :cond_38
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Listener required"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public unregister(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V
    .registers 5

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->localMain()V

    .line 90
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_b
    if-ltz v0, :cond_24

    .line 91
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;

    .line 92
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->listener:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    if-ne v2, p1, :cond_21

    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->active:Z

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->subscribers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 90
    :cond_21
    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    .line 94
    :cond_24
    return-void
.end method
