.class Lcom/mycomy/chat3/MainActivity$100000010$100000009;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000010;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000009"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000010;

.field private final val$dot2:Landroid/widget/TextView;

.field private final val$dot3:Landroid/widget/TextView;

.field private final val$indicator:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000010;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 13

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v6, v0

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    move-object v6, v0

    move-object v7, v1

    iput-object v7, v6, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->this$0:Lcom/mycomy/chat3/MainActivity$100000010;

    move-object v6, v0

    move-object v7, v2

    iput-object v7, v6, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$indicator:Landroid/widget/LinearLayout;

    move-object v6, v0

    move-object v7, v3

    iput-object v7, v6, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$dot2:Landroid/widget/TextView;

    move-object v6, v0

    move-object v7, v4

    iput-object v7, v6, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$dot3:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000010$100000009;)Lcom/mycomy/chat3/MainActivity$100000010;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->this$0:Lcom/mycomy/chat3/MainActivity$100000010;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$indicator:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_b

    :goto_a
    return-void

    :cond_b
    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->this$0:Lcom/mycomy/chat3/MainActivity$100000010;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000010;->access$0(Lcom/mycomy/chat3/MainActivity$100000010;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$dot2:Landroid/widget/TextView;

    invoke-static {v2, v3}, Lcom/mycomy/chat3/MainActivity;->access$1000049(Lcom/mycomy/chat3/MainActivity;Landroid/widget/TextView;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->this$0:Lcom/mycomy/chat3/MainActivity$100000010;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000010;->access$0(Lcom/mycomy/chat3/MainActivity$100000010;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity;->access$L1000006(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;

    move-object v8, v3

    move-object v3, v8

    move-object v4, v8

    move-object v5, v0

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$indicator:Landroid/widget/LinearLayout;

    move-object v7, v0

    iget-object v7, v7, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->val$dot3:Landroid/widget/TextView;

    invoke-direct {v4, v5, v6, v7}, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;-><init>(Lcom/mycomy/chat3/MainActivity$100000010$100000009;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    const/16 v4, 0xb4

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    goto :goto_a
.end method
