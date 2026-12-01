.class final Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Request"
.end annotation


# instance fields
.field final number:I

.field final op:I

.field final status:Ljava/lang/String;

.field final type:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 270
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 271
    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->status:Ljava/lang/String;

    iput p4, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->number:I

    .line 272
    return-void
.end method
