.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemNeteaseMembership;
.super Ljava/lang/Object;
.source "OemNeteaseMembership.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static include(ZZIZ)Z
    .registers 4

    .line 7
    if-eqz p0, :cond_d

    const/4 p0, -0x1

    if-eq p2, p0, :cond_d

    const/4 p0, 0x1

    if-eq p2, p0, :cond_c

    if-nez p1, :cond_c

    if-eqz p3, :cond_d

    :cond_c
    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method
