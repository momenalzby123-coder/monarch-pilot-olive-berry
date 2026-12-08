.class Lcom/mycomy/chat3/MainActivity$100000018;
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
    name = "100000018"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$100000018$100000017;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final val$code:Ljava/lang/String;

.field private final val$tvCopy:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 11

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, v0

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    move-object v5, v0

    move-object v6, v1

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000018;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v5, v0

    move-object v6, v2

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000018;->val$code:Ljava/lang/String;

    move-object v5, v0

    move-object v6, v3

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity$100000018;->val$tvCopy:Landroid/widget/TextView;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000018;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000018;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000018;->this$0:Lcom/mycomy/chat3/MainActivity;

    const-string v7, "clipboard"

    invoke-virtual {v6, v7}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/ClipboardManager;

    move-object v3, v6

    const-string v6, "code"

    move-object v7, v0

    iget-object v7, v7, Lcom/mycomy/chat3/MainActivity$100000018;->val$code:Ljava/lang/String;

    invoke-static {v6, v7}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v6

    move-object v4, v6

    move-object v6, v3

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000018;->this$0:Lcom/mycomy/chat3/MainActivity;

    const-string v7, "\u2713 \u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000018;->val$tvCopy:Landroid/widget/TextView;

    const-string v7, "\u2713"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000018;->val$tvCopy:Landroid/widget/TextView;

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000016()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000018;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v6

    new-instance v7, Lcom/mycomy/chat3/MainActivity$100000018$100000017;

    move-object v11, v7

    move-object v7, v11

    move-object v8, v11

    move-object v9, v0

    move-object v10, v0

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity$100000018;->val$tvCopy:Landroid/widget/TextView;

    invoke-direct {v8, v9, v10}, Lcom/mycomy/chat3/MainActivity$100000018$100000017;-><init>(Lcom/mycomy/chat3/MainActivity$100000018;Landroid/widget/TextView;)V

    const/16 v8, 0x5dc

    int-to-long v8, v8

    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v6

    return-void
.end method
