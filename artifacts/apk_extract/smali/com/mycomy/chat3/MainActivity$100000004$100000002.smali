.class Lcom/mycomy/chat3/MainActivity$100000004$100000002;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000004;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000004;

.field private final val$updateUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000004;Ljava/lang/String;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000004;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->val$updateUrl:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000004$100000002;)Lcom/mycomy/chat3/MainActivity$100000004;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000004;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    :try_start_3
    new-instance v6, Landroid/content/Intent;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    const-string v8, "android.intent.action.VIEW"

    move-object v9, v0

    iget-object v9, v9, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->val$updateUrl:Ljava/lang/String;

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    move-object v4, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000004;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity$100000004;->access$0(Lcom/mycomy/chat3/MainActivity$100000004;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v6

    move-object v7, v4

    invoke-virtual {v6, v7}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_20} :catch_2b

    :goto_20
    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000004;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity$100000004;->access$0(Lcom/mycomy/chat3/MainActivity$100000004;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v6

    invoke-virtual {v6}, Landroid/app/Activity;->finish()V

    return-void

    :catch_2b
    move-exception v6

    move-object v4, v6

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity$100000004$100000002;->this$0:Lcom/mycomy/chat3/MainActivity$100000004;

    invoke-static {v6}, Lcom/mycomy/chat3/MainActivity$100000004;->access$0(Lcom/mycomy/chat3/MainActivity$100000004;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v6

    const-string v7, "\u0644\u0627 \u064a\u0645\u0643\u0646 \u0641\u062a\u062d \u0627\u0644\u0631\u0627\u0628\u0637"

    const/4 v8, 0x0

    invoke-static {v6, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_20
.end method
