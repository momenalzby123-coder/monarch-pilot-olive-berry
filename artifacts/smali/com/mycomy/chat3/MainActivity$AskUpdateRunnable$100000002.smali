.class Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;

.field private final val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;Landroid/app/Dialog;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->val$dialog:Landroid/app/Dialog;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;)Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v3}, Landroid/app/Dialog;->dismiss()V

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;

    invoke-static {v3}, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->access$0(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v3

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->access$L1000030(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mycomy/chat3/MainActivity;->access$1000036(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    return-void
.end method
