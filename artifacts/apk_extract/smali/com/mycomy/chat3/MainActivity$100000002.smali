.class Lcom/mycomy/chat3/MainActivity$100000002;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;)V
    .registers 7

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity;->access$L1000005(Lcom/mycomy/chat3/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_b

    :goto_a
    return-void

    :cond_b
    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity;->access$1000034(Lcom/mycomy/chat3/MainActivity;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity;->access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    move-object v3, v0

    const-wide/16 v4, 0x2710

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000002;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000009(Lcom/mycomy/chat3/MainActivity;)Ljava/util/Random;

    move-result-object v6

    const/16 v7, 0x1f40

    invoke-virtual {v6, v7}, Ljava/util/Random;->nextInt(I)I

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    goto :goto_a
.end method
