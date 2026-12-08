.class Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000010$100000009;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000010$100000009;

.field private final val$dot3:Landroid/widget/TextView;

.field private final val$indicator:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000010$100000009;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 11

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000010$100000009;

    move-object v5, v0

    move-object v6, v2

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->val$indicator:Landroid/widget/LinearLayout;

    move-object v5, v0

    move-object v6, v3

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->val$dot3:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;)Lcom/mycomy/chat3/MainActivity$100000010$100000009;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000010$100000009;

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

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->val$indicator:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-nez v2, :cond_b

    :goto_a
    return-void

    :cond_b
    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000010$100000009;

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000010$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000010$100000009;)Lcom/mycomy/chat3/MainActivity$100000010;

    move-result-object v2

    invoke-static {v2}, Lcom/mycomy/chat3/MainActivity$100000010;->access$0(Lcom/mycomy/chat3/MainActivity$100000010;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v2

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000010$100000009$100000008;->val$dot3:Landroid/widget/TextView;

    invoke-static {v2, v3}, Lcom/mycomy/chat3/MainActivity;->access$1000049(Lcom/mycomy/chat3/MainActivity;Landroid/widget/TextView;)V

    goto :goto_a
.end method
