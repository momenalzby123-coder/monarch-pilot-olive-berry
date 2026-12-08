.class Lcom/mycomy/chat3/MainActivity$100000009$100000008;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity$100000009;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity$100000009;

.field private final val$err:Ljava/lang/String;

.field private final val$res:Ljava/lang/String;

.field private final val$st:I

.field private final val$wrapper:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity$100000009;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;)V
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

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    move-object v7, v0

    move-object v8, v2

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$wrapper:Landroid/widget/LinearLayout;

    move-object v7, v0

    move v8, v3

    iput v8, v7, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    move-object v7, v0

    move-object v8, v4

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$res:Ljava/lang/String;

    move-object v7, v0

    move-object v8, v5

    iput-object v8, v7, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$err:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000009$100000008;)Lcom/mycomy/chat3/MainActivity$100000009;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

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

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$S1000005(Lcom/mycomy/chat3/MainActivity;Z)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_26

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000006(Lcom/mycomy/chat3/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_27

    :cond_26
    :goto_26
    return-void

    :cond_27
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity;->access$L1000000(Lcom/mycomy/chat3/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$wrapper:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v0

    iget v5, v5, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000048(Lcom/mycomy/chat3/MainActivity;I)V

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$res:Ljava/lang/String;

    if-eqz v4, :cond_54

    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$res:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-ne v4, v5, :cond_107

    :cond_54
    const-string v4, "\u26a0\ufe0f "

    move-object v2, v4

    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    const/16 v5, 0x1ad

    if-ne v4, v5, :cond_82

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "\u0627\u0644\u0633\u064a\u0631\u0641\u0631 \u0645\u0632\u062f\u062d\u0645\u060c \u062d\u0627\u0648\u0644 \u0628\u0639\u062f \u0642\u0644\u064a\u0644"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    :goto_76
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v2

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000055(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    :goto_81
    goto :goto_26

    :cond_82
    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    const/16 v5, 0x191

    if-eq v4, v5, :cond_90

    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    const/16 v5, 0x193

    if-ne v4, v5, :cond_a9

    :cond_90
    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "\u062c\u0644\u0633\u0629 \u0627\u0644\u0627\u062a\u0635\u0627\u0644 \u0627\u0646\u062a\u0647\u062a\u060c \u062a\u062d\u062a\u0627\u062c \u062a\u062d\u062f\u064a\u062b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    goto :goto_76

    :cond_a9
    move-object v4, v0

    iget v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$st:I

    const/16 v5, 0x1f4

    if-lt v4, v5, :cond_c9

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "\u0627\u0644\u062e\u0627\u062f\u0645 \u0645\u0624\u0642\u062a\u0627\u064b \u063a\u064a\u0631 \u0645\u062a\u0627\u062d"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    goto :goto_76

    :cond_c9
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$err:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-le v4, v5, :cond_ed

    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$err:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    goto :goto_76

    :cond_ed
    new-instance v4, Ljava/lang/StringBuffer;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "\u062d\u062f\u062b \u062e\u0637\u0623\u060c \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u0627\u064b"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    goto/16 :goto_76

    :cond_107
    move-object v4, v0

    iget-object v4, v4, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->this$0:Lcom/mycomy/chat3/MainActivity$100000009;

    invoke-static {v4}, Lcom/mycomy/chat3/MainActivity$100000009;->access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;

    move-result-object v4

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000009$100000008;->val$res:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/mycomy/chat3/MainActivity;->access$1000055(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    goto/16 :goto_81
.end method
