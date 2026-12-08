.class Lcom/mycomy/chat3/MainActivity$100000018$100000017;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000018;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000017"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000018;

.field private final val$tvCopy:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000018;Landroid/widget/TextView;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000018$100000017;->this$0:Lcom/mycomy/chat3/MainActivity$100000018;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000018$100000017;->val$tvCopy:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000018$100000017;)Lcom/mycomy/chat3/MainActivity$100000018;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000018$100000017;->this$0:Lcom/mycomy/chat3/MainActivity$100000018;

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

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000018$100000017;->val$tvCopy:Landroid/widget/TextView;

    const-string v3, "\u0646\u0633\u062e"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity$100000018$100000017;->val$tvCopy:Landroid/widget/TextView;

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000018()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
