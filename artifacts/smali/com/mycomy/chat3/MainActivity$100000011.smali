.class Lcom/mycomy/chat3/MainActivity$100000011;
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
    name = "100000011"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$100000011$100000010;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final val$finalQ:Ljava/lang/String;

.field private final val$wrapper:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 11

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v5, v0

    move-object v6, v2

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000011;->val$finalQ:Ljava/lang/String;

    move-object v5, v0

    move-object v6, v3

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000011;->val$wrapper:Landroid/widget/LinearLayout;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v7, v0

    iget-object v7, v7, Lcom/mycomy/chat3/MainActivity$100000011;->val$finalQ:Ljava/lang/String;

    invoke-static {v6, v7}, Lcom/mycomy/chat3/MainActivity;->access$1000053(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v2, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000012(Lcom/mycomy/chat3/MainActivity;)I

    move-result v6

    move v3, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000013(Lcom/mycomy/chat3/MainActivity;)Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000011;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v6

    new-instance v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;

    move-object v14, v7

    move-object v7, v14

    move-object v8, v14

    move-object v9, v0

    move-object v10, v0

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity$100000011;->val$wrapper:Landroid/widget/LinearLayout;

    move v11, v3

    move-object v12, v2

    move-object v13, v4

    invoke-direct/range {v8 .. v13}, Lcom/mycomy/chat3/MainActivity$100000011$100000010;-><init>(Lcom/mycomy/chat3/MainActivity$100000011;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v6

    return-void
.end method
