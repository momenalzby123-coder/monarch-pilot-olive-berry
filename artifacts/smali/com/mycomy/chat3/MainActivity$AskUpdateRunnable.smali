.class Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x22
    name = "AskUpdateRunnable"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;,
        Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000003;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->url:Ljava/lang/String;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000030(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;)Ljava/lang/String;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->url:Ljava/lang/String;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v2, p0

    move-object/from16 v20, v2

    move-object/from16 v0, v20

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v20, v0

    invoke-static/range {v20 .. v20}, Lcom/mycomy/chat3/MainActivity;->access$L1000010(Lcom/mycomy/chat3/MainActivity;)Z

    move-result v20

    if-eqz v20, :cond_11

    :goto_10
    return-void

    :cond_11
    new-instance v20, Landroid/app/Dialog;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    const v23, 0x1030010

    invoke-direct/range {v21 .. v23}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    move-object/from16 v4, v20

    move-object/from16 v20, v4

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    move-result v20

    move-object/from16 v20, v4

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/app/Dialog;->setCancelable(Z)V

    new-instance v20, Landroid/widget/FrameLayout;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v5, v20

    move-object/from16 v20, v5

    const-string v21, "#CC000000"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v20

    move-object/from16 v20, v6

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v20, v6

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object/from16 v20, v6

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x1c

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    const/16 v23, 0x1c

    invoke-static/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v22

    move-object/from16 v23, v2

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v23, v0

    const/16 v24, 0x1c

    invoke-static/range {v23 .. v24}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v23

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0x1c

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/view/View;->setPadding(IIII)V

    new-instance v20, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    invoke-direct/range {v21 .. v21}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v7, v20

    move-object/from16 v20, v7

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v20, v7

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x18

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v20, v7

    const-string v21, "#141414"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v20, v7

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x2

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000012()I

    move-result v22

    invoke-virtual/range {v20 .. v22}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v20

    move-object/from16 v20, v8

    const-string v21, "\ud83d\udd04"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v8

    const/16 v21, 0x38

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v8

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v8

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0xc

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v20, v6

    move-object/from16 v21, v8

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v20

    move-object/from16 v20, v9

    const-string v21, "\u062a\u062d\u062f\u064a\u062b \u0645\u062a\u0627\u062d"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v9

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000013()I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v9

    const/16 v21, 0x18

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v9

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/mycomy/chat3/MainActivity;->access$L1000003(Lcom/mycomy/chat3/MainActivity;)Landroid/graphics/Typeface;

    move-result-object v21

    const/16 v22, 0x1

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move-object/from16 v20, v9

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v9

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0x8

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v20, v6

    move-object/from16 v21, v9

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, v20

    move-object/from16 v20, v10

    const-string v21, "\u0639\u0630\u0631\u0627\u064b \u0639\u0632\u064a\u0632\u064a\u060c \u064a\u0648\u062c\u062f \u0625\u0635\u062f\u0627\u0631 \u062c\u062f\u064a\u062f \u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642.\n\u0647\u0644 \u062a\u0631\u064a\u062f \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0622\u0646\u061f"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v10

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000014()I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v10

    const/16 v21, 0x10

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v10

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/mycomy/chat3/MainActivity;->access$L1000003(Lcom/mycomy/chat3/MainActivity;)Landroid/graphics/Typeface;

    move-result-object v21

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v20, v10

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v10

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x4

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    const/high16 v22, 0x3f800000    # 1.0f

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setLineSpacing(FF)V

    move-object/from16 v20, v10

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0x18

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v20, v6

    move-object/from16 v21, v10

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v11, v20

    move-object/from16 v20, v11

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v20, v11

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v12, v20

    move-object/from16 v20, v12

    const-string v21, "\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v12

    const/high16 v21, -0x1000000

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v12

    const/16 v21, 0x11

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v12

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/mycomy/chat3/MainActivity;->access$L1000003(Lcom/mycomy/chat3/MainActivity;)Landroid/graphics/Typeface;

    move-result-object v21

    const/16 v22, 0x1

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move-object/from16 v20, v12

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v12

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    const/16 v23, 0x10

    invoke-static/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v22

    move-object/from16 v23, v2

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v23, v0

    const/16 v24, 0x14

    invoke-static/range {v23 .. v24}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v23

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0x10

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v20, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    invoke-direct/range {v21 .. v21}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v13, v20

    move-object/from16 v20, v13

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v20, v13

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0xe

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v20, v13

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000012()I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    sget v20, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v21, 0x15

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_553

    new-instance v20, Landroid/graphics/drawable/RippleDrawable;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    const-string v22, "#66FFFFFF"

    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v22

    invoke-static/range {v22 .. v22}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v22

    move-object/from16 v23, v13

    move-object/from16 v24, v13

    invoke-direct/range {v21 .. v24}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v14, v20

    move-object/from16 v20, v12

    move-object/from16 v21, v14

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_354
    move-object/from16 v20, v12

    new-instance v21, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;

    move-object/from16 v26, v21

    move-object/from16 v21, v26

    move-object/from16 v22, v26

    move-object/from16 v23, v2

    move-object/from16 v24, v4

    invoke-direct/range {v22 .. v24}, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000002;-><init>(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;Landroid/app/Dialog;)V

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v20, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    const/16 v22, -0x1

    const/16 v23, -0x2

    invoke-direct/range {v21 .. v23}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v14, v20

    move-object/from16 v20, v14

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0xa

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move/from16 v0, v21

    move-object/from16 v1, v20

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    move-object/from16 v22, v14

    invoke-virtual/range {v20 .. v22}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v15, v20

    move-object/from16 v20, v15

    const-string v21, "\u062a\u0639\u0637\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v15

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000014()I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v15

    const/16 v21, 0x11

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v15

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/mycomy/chat3/MainActivity;->access$L1000003(Lcom/mycomy/chat3/MainActivity;)Landroid/graphics/Typeface;

    move-result-object v21

    const/16 v22, 0x1

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move-object/from16 v20, v15

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v15

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x14

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    const/16 v23, 0x10

    invoke-static/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v22

    move-object/from16 v23, v2

    move-object/from16 v0, v23

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v23, v0

    const/16 v24, 0x14

    invoke-static/range {v23 .. v24}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v23

    move-object/from16 v24, v2

    move-object/from16 v0, v24

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v24, v0

    const/16 v25, 0x10

    invoke-static/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v20, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    invoke-direct/range {v21 .. v21}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v16, v20

    move-object/from16 v20, v16

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v20, v16

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0xe

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v20, v16

    const-string v21, "#1E1E1E"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v20, v16

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    const/16 v22, 0x1

    invoke-static/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000074(Lcom/mycomy/chat3/MainActivity;I)I

    move-result v21

    invoke-static {}, Lcom/mycomy/chat3/MainActivity;->access$L1000018()I

    move-result v22

    invoke-virtual/range {v20 .. v22}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    sget v20, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v21, 0x15

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_55c

    new-instance v20, Landroid/graphics/drawable/RippleDrawable;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    const-string v22, "#33FFFFFF"

    invoke-static/range {v22 .. v22}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v22

    invoke-static/range {v22 .. v22}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v22

    move-object/from16 v23, v16

    move-object/from16 v24, v16

    invoke-direct/range {v21 .. v24}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v17, v20

    move-object/from16 v20, v15

    move-object/from16 v21, v17

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_49a
    move-object/from16 v20, v15

    new-instance v21, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000003;

    move-object/from16 v26, v21

    move-object/from16 v21, v26

    move-object/from16 v22, v26

    move-object/from16 v23, v2

    move-object/from16 v24, v4

    invoke-direct/range {v22 .. v24}, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable$100000003;-><init>(Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;Landroid/app/Dialog;)V

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v20, v11

    move-object/from16 v21, v15

    new-instance v22, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v26, v22

    move-object/from16 v22, v26

    move-object/from16 v23, v26

    const/16 v24, -0x1

    const/16 v25, -0x2

    invoke-direct/range {v23 .. v25}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual/range {v20 .. v22}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v20, v6

    move-object/from16 v21, v11

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v26, v20

    move-object/from16 v20, v26

    move-object/from16 v21, v26

    move-object/from16 v22, v2

    move-object/from16 v0, v22

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v22, v0

    invoke-static/range {v22 .. v22}, Lcom/mycomy/chat3/MainActivity;->access$1000073(Lcom/mycomy/chat3/MainActivity;)I

    move-result v22

    move/from16 v0, v22

    int-to-float v0, v0

    move/from16 v22, v0

    const v23, 0x3f59999a    # 0.85f

    mul-float v22, v22, v23

    move/from16 v0, v22

    float-to-int v0, v0

    move/from16 v22, v0

    const/16 v23, -0x2

    invoke-direct/range {v21 .. v23}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v17, v20

    move-object/from16 v20, v17

    const/16 v21, 0x11

    move/from16 v0, v21

    move-object/from16 v1, v20

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v17

    invoke-virtual/range {v20 .. v22}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    invoke-virtual/range {v20 .. v21}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    move-object/from16 v20, v4

    invoke-virtual/range {v20 .. v20}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v20

    move-object/from16 v18, v20

    move-object/from16 v20, v18

    if-eqz v20, :cond_54c

    move-object/from16 v20, v18

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity$AskUpdateRunnable;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/mycomy/chat3/MainActivity;->access$1000073(Lcom/mycomy/chat3/MainActivity;)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    const v22, 0x3f666666    # 0.9f

    mul-float v21, v21, v22

    move/from16 v0, v21

    float-to-int v0, v0

    move/from16 v21, v0

    const/16 v22, -0x2

    invoke-virtual/range {v20 .. v22}, Landroid/view/Window;->setLayout(II)V

    move-object/from16 v20, v18

    const v21, 0x106000d

    invoke-virtual/range {v20 .. v21}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    move-object/from16 v20, v18

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/view/Window;->setGravity(I)V

    :cond_54c
    move-object/from16 v20, v4

    invoke-virtual/range {v20 .. v20}, Landroid/app/Dialog;->show()V

    goto/16 :goto_10

    :cond_553
    move-object/from16 v20, v12

    move-object/from16 v21, v13

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_354

    :cond_55c
    move-object/from16 v20, v15

    move-object/from16 v21, v16

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_49a
.end method
