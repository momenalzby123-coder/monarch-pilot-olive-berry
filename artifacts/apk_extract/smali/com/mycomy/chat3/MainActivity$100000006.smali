.class Lcom/mycomy/chat3/MainActivity$100000006;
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
    name = "100000006"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$100000006$100000005;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final val$updateUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000006;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000006;->val$updateUrl:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000006;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000006;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object v1, p0

    move-object v2, p1

    :try_start_2
    new-instance v6, Landroid/content/Intent;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const-string v8, "android.intent.action.VIEW"

    move-object v9, v1

    iget-object v9, v9, Lcom/mycomy/chat3/MainActivity$100000006;->val$updateUrl:Ljava/lang/String;

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    move-object v4, v6

    move-object v6, v4

    const/high16 v7, 0x10000000

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v6

    move-object v6, v1

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000006;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_22} :catch_3a

    :goto_22
    move-object v6, v1

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000006;->this$0:Lcom/mycomy/chat3/MainActivity;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity;->access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;

    move-result-object v6

    new-instance v7, Lcom/mycomy/chat3/MainActivity$100000006$100000005;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    move-object v9, v1

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity$100000006$100000005;-><init>(Lcom/mycomy/chat3/MainActivity$100000006;)V

    const/16 v8, 0x258

    int-to-long v8, v8

    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v6

    return-void

    :catch_3a
    move-exception v6

    move-object v4, v6

    move-object v6, v1

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000006;->this$0:Lcom/mycomy/chat3/MainActivity;

    const-string v7, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637"

    const/4 v8, 0x1

    invoke-static {v6, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_22
.end method
