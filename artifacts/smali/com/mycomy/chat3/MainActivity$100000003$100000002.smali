.class Lcom/mycomy/chat3/MainActivity$100000003$100000002;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000003;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000003;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000003;)V
    .registers 7

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity$100000003$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000003;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000003$100000002;)Lcom/mycomy/chat3/MainActivity$100000003;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000003$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000003;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000003$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000003;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000003;->access$0(Lcom/mycomy/chat3/MainActivity$100000003;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->finish()V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/System;->exit(I)V

    return-void
.end method
