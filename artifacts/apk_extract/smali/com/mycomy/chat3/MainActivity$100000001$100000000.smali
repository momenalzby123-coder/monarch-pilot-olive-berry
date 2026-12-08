.class Lcom/mycomy/chat3/MainActivity$100000001$100000000;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000001;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000000"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000001;

.field private final val$m:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000001;Ljava/lang/String;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->val$m:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000001$100000000;)Lcom/mycomy/chat3/MainActivity$100000001;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000001;->access$0(Lcom/mycomy/chat3/MainActivity$100000001;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_f

    :goto_e
    return-void

    :cond_f
    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->val$m:Ljava/lang/String;

    if-eqz v2, :cond_3a

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000001;->access$0(Lcom/mycomy/chat3/MainActivity$100000001;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->val$m:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mycomy/chat3/MainActivity;->access$1000035(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000001;->access$0(Lcom/mycomy/chat3/MainActivity$100000001;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->val$m:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mycomy/chat3/MainActivity;->access$1000040(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    goto :goto_e

    :cond_3a
    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000001$100000000;->this$0:Lcom/mycomy/chat3/MainActivity$100000001;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000001;->access$0(Lcom/mycomy/chat3/MainActivity$100000001;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity;->access$1000029(Lcom/mycomy/chat3/MainActivity;)V

    goto :goto_e
.end method
