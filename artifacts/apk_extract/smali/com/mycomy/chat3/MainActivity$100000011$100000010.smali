.class Lcom/mycomy/chat3/MainActivity$100000011$100000010;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000011;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000010"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000011;

.field private final val$err:Ljava/lang/String;

.field private final val$res:Ljava/lang/String;

.field private final val$st:I

.field private final val$wrapper:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000011;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
    .registers 15

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v7, v0

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    move-object v7, v0

    move-object v8, v1

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    move-object v7, v0

    move-object v8, v2

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$wrapper:Landroid/widget/LinearLayout;

    move-object v7, v0

    move v8, v3

    iput v8, v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    move-object v7, v0

    move-object v8, v4

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$res:Ljava/lang/String;

    move-object v7, v0

    move-object v8, v5

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$err:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000011$100000010;)Lcom/mycomy/chat3/MainActivity$100000011;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$S1000004(Lcom/mycomy/chat3/MainActivity;Z)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_26

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000005(Lcom/mycomy/chat3/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_27

    :cond_26
    :goto_26
    return-void

    :cond_27
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000000(Lcom/mycomy/chat3/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$wrapper:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v0

    iget v5, v5, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000050(Lcom/mycomy/chat3/MainActivity;I)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$res:Ljava/lang/String;

    if-eqz v4, :cond_54

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$res:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-ne v4, v5, :cond_c6

    :cond_54
    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    const/16 v5, 0x1ad

    if-eq v4, v5, :cond_62

    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    const/16 v5, 0x1f7

    if-ne v4, v5, :cond_71

    :cond_62
    const-string v4, "\u26a0\ufe0f \u0627\u0644\u0633\u064a\u0631\u0641\u0631 \u0645\u0632\u062f\u062d\u0645\u060c \u062d\u0627\u0648\u0644 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    move-object v2, v4

    :goto_65
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v2

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000057(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    :goto_70
    goto :goto_26

    :cond_71
    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    const/16 v5, 0x191

    if-eq v4, v5, :cond_7f

    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    const/16 v5, 0x193

    if-ne v4, v5, :cond_83

    :cond_7f
    const-string v4, "\u26a0\ufe0f \u062c\u0644\u0633\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0646\u062a\u0647\u062a"

    move-object v2, v4

    goto :goto_65

    :cond_83
    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$st:I

    const/16 v5, 0x1f4

    if-lt v4, v5, :cond_8e

    const-string v4, "\u26a0\ufe0f \u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0624\u0642\u062a\u0627\u064b \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    move-object v2, v4

    goto :goto_65

    :cond_8e
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$err:Ljava/lang/String;

    const-string v5, "Timeout"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9d

    const-string v4, "\u26a0\ufe0f \u0627\u0646\u062a\u0647\u062a \u0627\u0644\u0645\u0647\u0644\u0629"

    move-object v2, v4

    goto :goto_65

    :cond_9d
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$err:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-le v4, v5, :cond_c2

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "\u26a0\ufe0f "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$err:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    goto :goto_65

    :cond_c2
    const-string v4, "\u26a0\ufe0f \u062d\u062f\u062b \u062e\u0637\u0623\u060c \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u0627\u064b"

    move-object v2, v4

    goto :goto_65

    :cond_c6
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->this$0:Lcom/mycomy/chat3/MainActivity$100000011;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000011;->access$0(Lcom/mycomy/chat3/MainActivity$100000011;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000011$100000010;->val$res:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000057(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    goto :goto_70
.end method
