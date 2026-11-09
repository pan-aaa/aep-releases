.class Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State$1;
.super Ljava/lang/Object;
.source "TurnDiagnostics.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;)V
    .registers 2

    .line 180
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics$State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 182
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "TurnDiagnostics"

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method
