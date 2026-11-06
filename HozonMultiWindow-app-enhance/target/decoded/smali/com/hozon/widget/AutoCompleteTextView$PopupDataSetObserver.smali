.class Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;
.super Landroid/database/DataSetObserver;
.source "AutoCompleteTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozon/widget/AutoCompleteTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PopupDataSetObserver"
.end annotation


# instance fields
.field private final mViewReference:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozon/widget/AutoCompleteTextView;",
            ">;"
        }
    .end annotation
.end field

.field private final updateRunnable:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    .line 1482
    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    .line 1498
    new-instance v0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver$1;

    invoke-direct {v0, p0}, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver$1;-><init>(Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;)V

    iput-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;->updateRunnable:Ljava/lang/Runnable;

    .line 1483
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;->mViewReference:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozon/widget/AutoCompleteTextView;Lcom/hozon/widget/AutoCompleteTextView$1;)V
    .locals 0

    .line 1479
    invoke-direct {p0, p1}, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;-><init>(Lcom/hozon/widget/AutoCompleteTextView;)V

    return-void
.end method

.method static synthetic access$900(Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 1479
    iget-object p0, p0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;->mViewReference:Ljava/lang/ref/WeakReference;

    return-object p0
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 1488
    iget-object v0, p0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;->mViewReference:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozon/widget/AutoCompleteTextView;

    if-eqz v0, :cond_0

    .line 1489
    invoke-static {v0}, Lcom/hozon/widget/AutoCompleteTextView;->access$800(Lcom/hozon/widget/AutoCompleteTextView;)Landroid/widget/ListAdapter;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1494
    iget-object v1, p0, Lcom/hozon/widget/AutoCompleteTextView$PopupDataSetObserver;->updateRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
