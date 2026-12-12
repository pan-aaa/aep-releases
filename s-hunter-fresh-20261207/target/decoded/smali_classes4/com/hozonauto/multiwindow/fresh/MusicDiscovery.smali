.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
    }
.end annotation


# static fields
.field private static final HELPER:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper"

.field public static final MAX_CANDIDATES:I = 0x40

.field private static final OEM_SIGNER:Ljava/lang/String; = "oem"

.field public static final PACKAGE:Ljava/lang/String; = "oem"

.field public static final RESEARCH_COMMIT:Ljava/lang/String; = "route-a-oem-media-chain"

.field public static final SERVICE:Ljava/lang/String; = "com.hozonauto.netahome.dockcard.media.MediaManager"

.field public static final SYSTEM_SESSION:Ljava/lang/String; = "@system-session"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 11

    .line 146
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne p3, v0, :cond_2

    const-string v0, "oem"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 147
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->scanOem(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    move-result-object p0

    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 148
    iget-object v0, p3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p3

    :cond_1
    goto :goto_0

    .line 149
    :cond_2
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-eq p3, v0, :cond_4

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->system:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne p3, v0, :cond_3

    goto :goto_1

    .line 180
    :cond_3
    :goto_0
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {p1, p2, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object p0

    return-object p0

    .line 151
    :cond_4
    :goto_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 152
    const/high16 v1, 0x8000000

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 153
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->signers(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 154
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 155
    nop

    .line 156
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v1, v1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v1, :cond_5

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    goto :goto_2

    :cond_5
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    .line 157
    :goto_2
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p3, v3, :cond_d

    .line 158
    new-instance v3, Landroid/content/ComponentName;

    invoke-direct {v3, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v7, 0x200

    invoke-virtual {v0, v3, v7}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object v3

    .line 159
    nop

    .line 160
    new-instance v8, Landroid/content/Intent;

    const-string v9, "android.media.browse.MediaBrowserService"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v8, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v8

    .line 160
    invoke-virtual {v0, v8, v7}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v7, v5

    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 162
    iget-object v9, v8, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v9, :cond_6

    iget-object v8, v8, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v8, v8, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {p2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    move v7, v4

    goto :goto_3

    .line 163
    :cond_7
    iget-boolean v0, v3, Landroid/content/pm/ServiceInfo;->exported:Z

    .line 164
    iget-object v8, v3, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz v8, :cond_8

    iget-object v8, v3, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_4

    :cond_8
    move v4, v5

    .line 165
    :goto_4
    if-eqz v7, :cond_b

    if-nez v0, :cond_9

    goto :goto_5

    .line 166
    :cond_9
    iget-boolean v7, v3, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-nez v7, :cond_a

    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move-object v1, p0

    goto :goto_6

    .line 167
    :cond_a
    if-eqz v4, :cond_c

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {p0, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_c

    .line 168
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move-object v1, p0

    goto :goto_6

    .line 165
    :cond_b
    :goto_5
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move-object v1, p0

    .line 169
    :cond_c
    :goto_6
    move v9, v0

    move v10, v4

    goto :goto_7

    :cond_d
    const-string v0, "@system-session"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move v9, v4

    move v10, v5

    goto :goto_7

    .line 170
    :cond_e
    const-string v0, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_f

    .line 171
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move v9, v4

    move v10, v5

    goto :goto_7

    .line 170
    :cond_f
    move v9, v4

    move v10, v5

    .line 172
    :goto_7
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_10

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    :cond_10
    move-object v8, v1

    .line 173
    move-object p0, v2

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_11

    invoke-virtual {p0, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3

    :cond_11
    move-object v5, p0

    move-object v3, p1

    move-object v4, p2

    move-object v7, p3

    :try_start_1
    invoke-direct/range {v2 .. v10}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZ)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-object v2

    .line 178
    :catch_0
    move-exception v0

    goto :goto_8

    .line 177
    :catch_1
    move-exception v0

    goto :goto_9

    .line 175
    :catch_2
    move-exception v0

    goto :goto_a

    .line 178
    :catch_3
    move-exception v0

    move-object v3, p1

    move-object v4, p2

    :goto_8
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {v3, v4, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object p0

    return-object p0

    .line 177
    :catch_4
    move-exception v0

    move-object v3, p1

    move-object v4, p2

    :goto_9
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {v3, v4, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object p0

    return-object p0

    .line 175
    :catch_5
    move-exception v0

    move-object v3, p1

    move-object v4, p2

    .line 176
    :goto_a
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {v3, v4, p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object p0

    return-object p0
.end method

.method private static missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 9

    .line 184
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    const-string v1, "oem"

    move-object v2, v1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    if-nez p1, :cond_1

    const-string p1, "com.hozonauto.netahome.dockcard.media.MediaManager"

    .line 185
    :cond_1
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p0, "\u65e7\u97f3\u6e90\u8bb0\u5f55\uff08\u8bf7\u91cd\u65b0\u9009\u62e9\u5177\u4f53\u97f3\u6e90\uff09"

    :cond_2
    move-object v3, p0

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v4, ""

    move-object v2, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZ)V

    .line 184
    return-object v0
.end method

.method public static protocol(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
    .locals 0

    .line 142
    if-eqz p1, :cond_0

    iget-object p0, p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne p0, p1, :cond_0

    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static scan(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;
    .locals 14

    .line 107
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->scanOem(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    move-result-object v0

    .line 108
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 109
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-virtual {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 110
    :cond_0
    iget v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    iget v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    iget v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    .line 111
    nop

    .line 113
    const/16 v5, 0x40

    const/4 v6, 0x1

    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v8, Landroid/content/Intent;

    const-string v9, "android.media.browse.MediaBrowserService"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v9, 0x200

    invoke-virtual {v0, v8, v9}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 115
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 116
    iget-object v8, v8, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 117
    if-eqz v8, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v8, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_1

    .line 118
    :cond_2
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v9

    if-lt v9, v5, :cond_3

    move v7, v6

    goto :goto_2

    .line 119
    :cond_3
    iget-object v9, v8, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v8, v8, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {p0, v9, v8, v10}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v8

    .line 120
    invoke-virtual {v8}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    goto :goto_1

    .line 122
    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 124
    :catch_0
    move-exception v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 123
    :catch_1
    move-exception v0

    add-int/lit8 v3, v3, 0x1

    .line 124
    :goto_3
    nop

    .line 125
    :goto_4
    const-string v0, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_8

    .line 127
    :try_start_1
    const-string v0, "media_session"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 128
    if-eqz v0, :cond_7

    const/4 v8, 0x0

    invoke-virtual {v0, v8}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/session/MediaController;

    .line 129
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_5

    .line 130
    :cond_5
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v9

    if-lt v9, v5, :cond_6

    goto :goto_6

    .line 131
    :cond_6
    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "@system-session"

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->system:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {p0, v8, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v8

    .line 132
    invoke-virtual {v8}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2

    .line 133
    goto :goto_5

    .line 134
    :cond_7
    move v6, v7

    :goto_6
    add-int/lit8 v2, v2, 0x1

    .line 136
    move v10, v2

    move v11, v3

    move v12, v4

    move v13, v6

    goto :goto_8

    :catch_2
    move-exception v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 135
    :catch_3
    move-exception v0

    add-int/lit8 v3, v3, 0x1

    .line 136
    nop

    :goto_7
    move v10, v2

    move v11, v3

    move v12, v4

    move v13, v7

    goto :goto_8

    .line 137
    :cond_8
    add-int/lit8 v3, v3, 0x1

    move v10, v2

    move v11, v3

    move v12, v4

    move v13, v7

    .line 138
    :goto_8
    new-instance v8, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    new-instance v9, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v9, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct/range {v8 .. v13}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;-><init>(Ljava/util/List;IIIZ)V

    return-object v8
.end method

.method private static scanOem(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;
    .locals 8

    .line 77
    new-instance p0, Ljava/util/concurrent/FutureTask;

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$1;-><init>()V

    invoke-direct {p0, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 96
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Ljava/util/concurrent/FutureTask;->run()V

    goto :goto_0

    .line 97
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 98
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;-><init>(Ljava/util/List;IIIZ)V

    return-object v1

    .line 99
    :cond_1
    :goto_0
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x2

    invoke-virtual {p0, v3, v4, v0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;-><init>(Ljava/util/List;IIIZ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    .line 100
    :catch_0
    move-exception v0

    .line 101
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    .line 102
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;-><init>(Ljava/util/List;IIIZ)V

    return-object v1
.end method

.method public static signers(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 208
    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/high16 v1, 0x8000000

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 209
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-nez p1, :cond_0

    return-object v0

    .line 210
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 211
    if-eqz p0, :cond_6

    array-length p1, p0

    if-nez p1, :cond_1

    goto/16 :goto_3

    .line 212
    :cond_1
    new-instance p1, Ljava/util/TreeSet;

    invoke-direct {p1}, Ljava/util/TreeSet;-><init>()V

    .line 213
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    .line 214
    const-string v5, "SHA-256"

    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v5

    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    .line 215
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 216
    array-length v6, v4

    move v7, v2

    :goto_1
    if-ge v7, v6, :cond_2

    aget-byte v8, v4, v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v10, "%02x"

    and-int/lit16 v8, v8, 0xff

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 217
    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 213
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 219
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 220
    invoke-virtual {p1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 221
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_4

    const/16 v2, 0x3b

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    :cond_4
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    goto :goto_2

    .line 224
    :cond_5
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 211
    :cond_6
    :goto_3
    return-object v0

    .line 225
    :catch_0
    move-exception p0

    return-object v0
.end method

.method public static source(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)I
    .locals 3

    .line 194
    const/4 v0, -0x1

    if-eqz p0, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v1, v2, :cond_2

    const-string v1, "oem"

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    .line 195
    const-string v2, "com.hozonauto.netahome.dockcard.media.MediaManager#"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    :try_start_0
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    const-string v1, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 198
    if-lt p0, v2, :cond_1

    const/16 v1, 0x8

    if-gt p0, v1, :cond_1

    move v0, p0

    :cond_1
    return v0

    .line 199
    :catch_0
    move-exception p0

    return v0

    .line 195
    :cond_2
    :goto_0
    return v0
.end method

.method public static validName(Ljava/lang/String;I)Z
    .locals 1

    .line 190
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-gt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static validSigners(Ljava/lang/String;)Z
    .locals 1

    .line 203
    const-string v0, "oem"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p0, :cond_0

    const-string v0, "(?i)[0-9a-f]{64}([,;][0-9a-f]{64})*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
