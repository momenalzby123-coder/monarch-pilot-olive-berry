.class Lcom/mycomy/chat3/MainActivity$100000001;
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
    name = "100000001"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$100000001$100000000;
    }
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

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity$100000001;->this$0:Lcom/mycomy/chat3/MainActivity;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000001;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000001;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000001;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$1000036(Lcom/mycomy/chat3/MainActivity;)Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000001;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v4

    new-instance v5, Lcom/mycomy/chat3/MainActivity$100000001$100000000;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    move-object v7, v0

    move-object v8, v2

    invoke-direct {v6, v7, v8}, Lcom/mycomy/chat3/MainActivity$100000001$100000000;-><init>(Lcom/mycomy/chat3/MainActivity$100000001;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v4

    return-void
.end method
