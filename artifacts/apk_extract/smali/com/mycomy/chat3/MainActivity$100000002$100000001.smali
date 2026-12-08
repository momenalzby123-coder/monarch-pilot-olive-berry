.class Lcom/mycomy/chat3/MainActivity$100000002$100000001;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000002;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000002;

.field private final val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000002;Ljava/lang/String;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->val$msg:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000002$100000001;)Lcom/mycomy/chat3/MainActivity$100000002;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000002;->access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$S1000007(Lcom/mycomy/chat3/MainActivity;Z)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000002;->access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_26

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000002;->access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000006(Lcom/mycomy/chat3/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_27

    :cond_26
    :goto_26
    return-void

    :cond_27
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->val$msg:Ljava/lang/String;

    if-eqz v4, :cond_4d

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->val$msg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000002;->access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v2

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000033(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4d

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000002$100000001;->this$0:Lcom/mycomy/chat3/MainActivity$100000002;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000002;->access$0(Lcom/mycomy/chat3/MainActivity$100000002;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v2

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000038(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    :cond_4d
    goto :goto_26
.end method
