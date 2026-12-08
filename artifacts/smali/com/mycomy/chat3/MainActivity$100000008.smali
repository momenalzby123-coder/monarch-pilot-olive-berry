.class Lcom/mycomy/chat3/MainActivity$100000008;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final val$btnSend:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Landroid/widget/TextView;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000008;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000008;->val$btnSend:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000008;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000008;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    :try_start_3
    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000008;->this$0:Lcom/mycomy/chat3/MainActivity;

    const-string v6, "vibrator"

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Vibrator;

    move-object v3, v5

    move-object v5, v3

    if-eqz v5, :cond_18

    move-object v5, v3

    const/16 v6, 0x14

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18} :catch_28

    :cond_18
    :goto_18
    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000008;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000008;->val$btnSend:Landroid/widget/TextView;

    invoke-static {v5, v6}, Lcom/mycomy/chat3/MainActivity;->access$1000046(Lcom/mycomy/chat3/MainActivity;Landroid/view/View;)V

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000008;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v5}, Lcom/mycomy/chat3/MainActivity;->access$1000049(Lcom/mycomy/chat3/MainActivity;)V

    return-void

    :catch_28
    move-exception v5

    move-object v3, v5

    goto :goto_18
.end method
