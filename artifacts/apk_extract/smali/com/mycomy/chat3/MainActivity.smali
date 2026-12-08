.class public Lcom/mycomy/chat3/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mycomy/chat3/MainActivity$MessagePart;,
        Lcom/mycomy/chat3/MainActivity$100000001;,
        Lcom/mycomy/chat3/MainActivity$100000002;,
        Lcom/mycomy/chat3/MainActivity$100000004;,
        Lcom/mycomy/chat3/MainActivity$100000006;,
        Lcom/mycomy/chat3/MainActivity$100000007;,
        Lcom/mycomy/chat3/MainActivity$100000008;,
        Lcom/mycomy/chat3/MainActivity$100000009;,
        Lcom/mycomy/chat3/MainActivity$100000011;,
        Lcom/mycomy/chat3/MainActivity$100000012;,
        Lcom/mycomy/chat3/MainActivity$100000015;,
        Lcom/mycomy/chat3/MainActivity$100000016;,
        Lcom/mycomy/chat3/MainActivity$100000018;,
        Lcom/mycomy/chat3/MainActivity$100000019;
    }
.end annotation


# static fields
.field private static final CHECK_INTERVAL_MS:J = 0x1L

.field private static final COLOR_ACCENT:I

.field private static final COLOR_BG:I = -0x1000000

.field private static final COLOR_BORDER:I

.field private static final COLOR_BUBBLE_AI:I

.field private static final COLOR_BUBBLE_U:I

.field private static final COLOR_INPUT_BG:I

.field private static final COLOR_TEXT:I

.field private static final COLOR_TEXT_DIM:I

.field private static final K1:[I

.field private static final K2:[I


# instance fields
.field private chatContainer:Landroid/widget/LinearLayout;

.field private etInput:Landroid/widget/EditText;

.field private font:Landroid/graphics/Typeface;

.field private handler:Landroid/os/Handler;

.field private isLoading:Z

.field private lastError:Ljava/lang/String;

.field private lastHttpStatus:I

.field private nextAiAt:J

.field private penaltyMs:J

.field private polling:Z

.field private rnd:Ljava/util/Random;

.field private scrollChat:Landroid/widget/ScrollView;

.field private updateActive:Z

.field private updateRunnable:Ljava/lang/Runnable;


# direct methods
.method static final constructor <clinit>()V
    .registers 3

    const-string v2, "#4FC3F7"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    const-string v2, "#F0F0F0"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    const-string v2, "#B0B0B0"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    const-string v2, "#1F1F1F"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_U:I

    const-string v2, "#0D0D0D"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_AI:I

    const-string v2, "#141414"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_INPUT_BG:I

    const-string v2, "#2A2A2A"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    const/16 v2, 0x2e

    new-array v2, v2, [I

    fill-array-data v2, :array_4c

    sput-object v2, Lcom/mycomy/chat3/MainActivity;->K1:[I

    const/16 v2, 0xa

    new-array v2, v2, [I

    fill-array-data v2, :array_ac

    sput-object v2, Lcom/mycomy/chat3/MainActivity;->K2:[I

    return-void

    nop

    :array_4c
    .array-data 4
        0x37
        0x37
        0x39
        0x38
        0x30
        0x34
        0x36
        0x35
        0x38
        0x36
        0x3a
        0x41
        0x41
        0x47
        0x7a
        0x74
        0x48
        0x6a
        0x57
        0x68
        0x73
        0x54
        0x42
        0x55
        0x6f
        0x34
        0x53
        0x4f
        0x6a
        0x4a
        0x46
        0x4c
        0x72
        0x61
        0x42
        0x76
        0x76
        0x70
        0x4f
        0x53
        0x78
        0x41
        0x65
        0x2d
        0x75
        0x6f
    .end array-data

    :array_ac
    .array-data 4
        0x37
        0x33
        0x38
        0x39
        0x35
        0x34
        0x35
        0x30
        0x32
        0x39
    .end array-data
.end method

.method public constructor <init>()V
    .registers 8

    move-object v1, p0

    move-object v3, v1

    invoke-direct {v3}, Landroid/app/Activity;-><init>()V

    move-object v3, v1

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/mycomy/chat3/MainActivity;->isLoading:Z

    move-object v3, v1

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    move-object v3, v1

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/mycomy/chat3/MainActivity;->polling:Z

    move-object v3, v1

    new-instance v4, Landroid/os/Handler;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    move-object v3, v1

    new-instance v4, Ljava/util/Random;

    move-object v6, v4

    move-object v4, v6

    move-object v5, v6

    invoke-direct {v5}, Ljava/util/Random;-><init>()V

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    move-object v3, v1

    const/4 v4, 0x0

    int-to-long v4, v4

    iput-wide v4, v3, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    move-object v3, v1

    const/4 v4, 0x0

    int-to-long v4, v4

    iput-wide v4, v3, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    move-object v3, v1

    const/4 v4, 0x0

    iput v4, v3, Lcom/mycomy/chat3/MainActivity;->lastHttpStatus:I

    move-object v3, v1

    const-string v4, ""

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    return-void
.end method

.method static access$1000029(Lcom/mycomy/chat3/MainActivity;)V
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Lcom/mycomy/chat3/MainActivity;->startNormalApp()V

    return-void
.end method

.method static access$1000034(Lcom/mycomy/chat3/MainActivity;)V
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Lcom/mycomy/chat3/MainActivity;->performUpdateCheck()V

    return-void
.end method

.method static access$1000035(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)Z
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->isUrl(Ljava/lang/String;)Z

    move-result v4

    move v0, v4

    return v0
.end method

.method static access$1000036(Lcom/mycomy/chat3/MainActivity;)Ljava/lang/String;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Lcom/mycomy/chat3/MainActivity;->fetchLatestOwnerMessage()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    return-object v0
.end method

.method static access$1000040(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->showMandatoryUpdateDialog(Ljava/lang/String;)V

    return-void
.end method

.method static access$1000046(Lcom/mycomy/chat3/MainActivity;Landroid/view/View;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->animateButtonPress(Landroid/view/View;)V

    return-void
.end method

.method static access$1000049(Lcom/mycomy/chat3/MainActivity;)V
    .registers 5

    move-object v0, p0

    move-object v3, v0

    invoke-direct {v3}, Lcom/mycomy/chat3/MainActivity;->sendMessage()V

    return-void
.end method

.method static access$1000050(Lcom/mycomy/chat3/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->applyRateLimit(I)V

    return-void
.end method

.method static access$1000053(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->callAI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    return-object v0
.end method

.method static access$1000057(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    return-void
.end method

.method static access$1000065(Lcom/mycomy/chat3/MainActivity;Landroid/widget/TextView;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity;->animateDot(Landroid/widget/TextView;)V

    return-void
.end method

.method static access$L1000000(Lcom/mycomy/chat3/MainActivity;)Landroid/widget/LinearLayout;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000001(Lcom/mycomy/chat3/MainActivity;)Landroid/widget/ScrollView;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000004(Lcom/mycomy/chat3/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-boolean v3, v3, Lcom/mycomy/chat3/MainActivity;->isLoading:Z

    move v0, v3

    return v0
.end method

.method static access$L1000005(Lcom/mycomy/chat3/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-boolean v3, v3, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    move v0, v3

    return v0
.end method

.method static access$L1000006(Lcom/mycomy/chat3/MainActivity;)Z
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-boolean v3, v3, Lcom/mycomy/chat3/MainActivity;->polling:Z

    move v0, v3

    return v0
.end method

.method static access$L1000007(Lcom/mycomy/chat3/MainActivity;)Landroid/os/Handler;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000009(Lcom/mycomy/chat3/MainActivity;)Ljava/util/Random;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000012(Lcom/mycomy/chat3/MainActivity;)I
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget v3, v3, Lcom/mycomy/chat3/MainActivity;->lastHttpStatus:I

    move v0, v3

    return v0
.end method

.method static access$L1000013(Lcom/mycomy/chat3/MainActivity;)Ljava/lang/String;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    move-object v0, v3

    return-object v0
.end method

.method static access$L1000014()J
    .registers 4

    sget-wide v2, Lcom/mycomy/chat3/MainActivity;->CHECK_INTERVAL_MS:J

    move-wide v0, v2

    return-wide v0
.end method

.method static access$L1000016()I
    .registers 3

    sget v2, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    move v0, v2

    return v0
.end method

.method static access$L1000018()I
    .registers 3

    sget v2, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    move v0, v2

    return v0
.end method

.method static access$S1000000(Lcom/mycomy/chat3/MainActivity;Landroid/widget/LinearLayout;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    return-void
.end method

.method static access$S1000001(Lcom/mycomy/chat3/MainActivity;Landroid/widget/ScrollView;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    return-void
.end method

.method static access$S1000004(Lcom/mycomy/chat3/MainActivity;Z)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput-boolean v5, v4, Lcom/mycomy/chat3/MainActivity;->isLoading:Z

    return-void
.end method

.method static access$S1000005(Lcom/mycomy/chat3/MainActivity;Z)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput-boolean v5, v4, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    return-void
.end method

.method static access$S1000006(Lcom/mycomy/chat3/MainActivity;Z)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput-boolean v5, v4, Lcom/mycomy/chat3/MainActivity;->polling:Z

    return-void
.end method

.method static access$S1000007(Lcom/mycomy/chat3/MainActivity;Landroid/os/Handler;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    return-void
.end method

.method static access$S1000009(Lcom/mycomy/chat3/MainActivity;Ljava/util/Random;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    return-void
.end method

.method static access$S1000012(Lcom/mycomy/chat3/MainActivity;I)V
    .registers 8

    move-object v0, p0

    move v1, p1

    move-object v4, v0

    move v5, v1

    iput v5, v4, Lcom/mycomy/chat3/MainActivity;->lastHttpStatus:I

    return-void
.end method

.method static access$S1000013(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    return-void
.end method

.method static access$S1000014(J)V
    .registers 8

    move-wide v0, p0

    move-wide v4, v0

    sput-wide v4, Lcom/mycomy/chat3/MainActivity;->CHECK_INTERVAL_MS:J

    return-void
.end method

.method static access$S1000016(I)V
    .registers 5

    move v0, p0

    move v3, v0

    sput v3, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    return-void
.end method

.method static access$S1000018(I)V
    .registers 5

    move v0, p0

    move v3, v0

    sput v3, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    return-void
.end method

.method private addAIMessage(Ljava/lang/String;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p1

    move-object v8, v0

    move-object v9, v1

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->parseAllBlocks(Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    move-object v3, v8

    const/4 v8, 0x0

    move v4, v8

    :goto_c
    move v8, v4

    move-object v9, v3

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    if-lt v8, v9, :cond_55

    move-object v8, v3

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_54

    new-instance v8, Landroid/widget/LinearLayout;

    move-object v14, v8

    move-object v8, v14

    move-object v9, v14

    move-object v10, v0

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v4, v8

    move-object v8, v4

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v8, v4

    const v9, 0x800003

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v8, v4

    const/4 v9, 0x0

    move-object v10, v0

    const/4 v11, 0x5

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x5

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    move-object v8, v4

    move-object v9, v0

    const-string v10, "..."

    const/4 v11, 0x0

    invoke-direct {v9, v10, v11}, Lcom/mycomy/chat3/MainActivity;->createBubbleText(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v8, v0

    move-object v9, v4

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->addWithAnimation(Landroid/view/View;)V

    :cond_54
    return-void

    :cond_55
    move-object v8, v3

    move v9, v4

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object v5, v8

    move-object v8, v5

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity$MessagePart;->type:Ljava/lang/String;

    const-string v9, "text"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b5

    move-object v8, v5

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity$MessagePart;->content:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x0

    if-ne v8, v9, :cond_7a

    :cond_77
    :goto_77
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_7a
    new-instance v8, Landroid/widget/LinearLayout;

    move-object v14, v8

    move-object v8, v14

    move-object v9, v14

    move-object v10, v0

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v8

    move-object v8, v6

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v8, v6

    const v9, 0x800003

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v8, v6

    const/4 v9, 0x0

    move-object v10, v0

    const/4 v11, 0x4

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x4

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    move-object v8, v6

    move-object v9, v0

    move-object v10, v5

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity$MessagePart;->content:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-direct {v9, v10, v11}, Lcom/mycomy/chat3/MainActivity;->createBubbleText(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v8, v0

    move-object v9, v6

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->addWithAnimation(Landroid/view/View;)V

    goto :goto_77

    :cond_b5
    move-object v8, v5

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity$MessagePart;->type:Ljava/lang/String;

    const-string v9, "code"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_77

    new-instance v8, Landroid/widget/LinearLayout;

    move-object v14, v8

    move-object v8, v14

    move-object v9, v14

    move-object v10, v0

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v6, v8

    move-object v8, v6

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v8, v6

    const v9, 0x800003

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v8, v6

    const/4 v9, 0x0

    move-object v10, v0

    const/4 v11, 0x4

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x4

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    move-object v8, v6

    move-object v9, v0

    move-object v10, v5

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity$MessagePart;->content:Ljava/lang/String;

    move-object v11, v5

    iget-object v11, v11, Lcom/mycomy/chat3/MainActivity$MessagePart;->language:Ljava/lang/String;

    invoke-direct {v9, v10, v11}, Lcom/mycomy/chat3/MainActivity;->buildCodeBlock(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v8, v0

    move-object v9, v6

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->addWithAnimation(Landroid/view/View;)V

    goto/16 :goto_77
.end method

.method private addUserMessage(Ljava/lang/String;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    new-instance v7, Landroid/widget/LinearLayout;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v3, v7

    move-object v7, v3

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v7, v3

    const v8, 0x800005

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v7, v3

    const/4 v8, 0x0

    move-object v9, v0

    const/4 v10, 0x5

    invoke-direct {v9, v10}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    move-object v11, v0

    const/4 v12, 0x5

    invoke-direct {v11, v12}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/view/View;->setPadding(IIII)V

    new-instance v7, Landroid/widget/TextView;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v7

    move-object v7, v4

    move-object v8, v1

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v4

    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v7, v4

    const/16 v8, 0xe

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v7, v4

    move-object v8, v0

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object v7, v4

    move-object v8, v0

    const/16 v9, 0xe

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    move-object v9, v0

    const/16 v10, 0xa

    invoke-direct {v9, v10}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v9

    move-object v10, v0

    const/16 v11, 0xe

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    move-object v11, v0

    const/16 v12, 0xa

    invoke-direct {v11, v12}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v7, v4

    move-object v8, v0

    invoke-direct {v8}, Lcom/mycomy/chat3/MainActivity;->getScreenWidth()I

    move-result v8

    int-to-double v8, v8

    const-wide v10, 0x3fe8f5c28f5c28f6L    # 0.78

    mul-double/2addr v8, v10

    double-to-int v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v5, v7

    move-object v7, v5

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v7, v5

    move-object v8, v0

    const/16 v9, 0x12

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object v7, v5

    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_U:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v7, v4

    move-object v8, v5

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object v7, v3

    move-object v8, v4

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v7, v0

    move-object v8, v3

    invoke-direct {v7, v8}, Lcom/mycomy/chat3/MainActivity;->addWithAnimation(Landroid/view/View;)V

    return-void
.end method

.method private addWithAnimation(Landroid/view/View;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object v1, p0

    move-object v2, p1

    move-object v7, v1

    iget-object v7, v7, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    move-object v8, v2

    invoke-virtual {v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/view/animation/AlphaAnimation;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v10}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v4, v7

    move-object v7, v4

    const/16 v8, 0xfa

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    new-instance v7, Landroid/view/animation/TranslateAnimation;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    const/4 v9, 0x0

    int-to-float v9, v9

    const/4 v10, 0x0

    int-to-float v10, v10

    move-object v11, v1

    const/16 v12, 0xf

    invoke-direct {v11, v12}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v11

    int-to-float v11, v11

    const/4 v12, 0x0

    int-to-float v12, v12

    invoke-direct {v8, v9, v10, v11, v12}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    move-object v5, v7

    move-object v7, v5

    const/16 v8, 0xfa

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    move-object v7, v2

    move-object v8, v4

    invoke-virtual {v7, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    move-object v7, v2

    move-object v8, v5

    invoke-virtual {v7, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    move-object v7, v1

    invoke-direct {v7}, Lcom/mycomy/chat3/MainActivity;->scrollToBottom()V

    return-void
.end method

.method private animateButtonPress(Landroid/view/View;)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v5, Landroid/view/animation/ScaleAnimation;

    move-object v15, v5

    move-object v5, v15

    move-object v6, v15

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f59999a    # 0.85f

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3f59999a    # 0.85f

    const/4 v11, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    const/high16 v14, 0x3f000000    # 0.5f

    invoke-direct/range {v6 .. v14}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    move-object v3, v5

    move-object v5, v3

    const/16 v6, 0x64

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Landroid/view/animation/Animation;->setDuration(J)V

    move-object v5, v3

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    move-object v5, v1

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/mycomy/chat3/MainActivity$100000009;

    move-object v15, v6

    move-object v6, v15

    move-object v7, v15

    move-object v8, v0

    move-object v9, v1

    invoke-direct {v7, v8, v9}, Lcom/mycomy/chat3/MainActivity$100000009;-><init>(Lcom/mycomy/chat3/MainActivity;Landroid/view/View;)V

    const/16 v7, 0x6e

    int-to-long v7, v7

    invoke-virtual {v5, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v5

    return-void
.end method

.method private animateDot(Landroid/widget/TextView;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v7, Landroid/view/animation/AlphaAnimation;

    move-object/from16 v17, v7

    move-object/from16 v7, v17

    move-object/from16 v8, v17

    const v9, 0x3e99999a    # 0.3f

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v9, v10}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    move-object v4, v7

    move-object v7, v4

    const/16 v8, 0xc8

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    move-object v7, v4

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    move-object v7, v4

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Landroid/view/animation/Animation;->setRepeatMode(I)V

    move-object v7, v2

    move-object v8, v4

    invoke-virtual {v7, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    new-instance v7, Landroid/view/animation/ScaleAnimation;

    move-object/from16 v17, v7

    move-object/from16 v7, v17

    move-object/from16 v8, v17

    const/high16 v9, 0x3f800000    # 1.0f

    const v10, 0x3fb33333    # 1.4f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x3fb33333    # 1.4f

    const/4 v13, 0x1

    const/high16 v14, 0x3f000000    # 0.5f

    const/4 v15, 0x1

    const/high16 v16, 0x3f000000    # 0.5f

    invoke-direct/range {v8 .. v16}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    move-object v5, v7

    move-object v7, v5

    const/16 v8, 0xc8

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9}, Landroid/view/animation/Animation;->setDuration(J)V

    move-object v7, v5

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    move-object v7, v5

    const/4 v8, 0x2

    invoke-virtual {v7, v8}, Landroid/view/animation/Animation;->setRepeatMode(I)V

    move-object v7, v2

    move-object v8, v5

    invoke-virtual {v7, v8}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method private applyRateLimit(I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    return-void

    move-object v1, p0

    move v2, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    move-wide v4, p1

    move p1, v2

    const/16 p2, 0xc8

    if-lt p1, p2, :cond_2b

    move p1, v2

    const/16 p2, 0x12c

    if-ge p1, p2, :cond_2b

    move-object p1, v1

    const/4 p2, 0x0

    int-to-long p2, p2

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    move-object p1, v1

    move-wide p2, v4

    const/16 p4, 0x4b0

    int-to-long p4, p4

    add-long/2addr p2, p4

    move-object p4, v1

    iget-object p4, p4, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    const/16 p5, 0x320

    invoke-virtual {p4, p5}, Ljava/util/Random;->nextInt(I)I

    move-result p4

    int-to-long p4, p4

    add-long/2addr p2, p4

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    :goto_2a
    return-void

    :cond_2b
    move p1, v2

    const/16 p2, 0x1ad

    if-eq p1, p2, :cond_35

    move p1, v2

    const/16 p2, 0x1f7

    if-ne p1, p2, :cond_6b

    :cond_35
    move-object p1, v1

    iget-wide p1, p1, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    const/16 p3, 0x1f40

    int-to-long p3, p3

    cmp-long p1, p1, p3

    if-gez p1, :cond_59

    move-object p1, v1

    const/16 p2, 0x1f40

    int-to-long p2, p2

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    :goto_45
    move-object p1, v1

    move-wide p2, v4

    move-object p4, v1

    iget-wide p4, p4, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    add-long/2addr p2, p4

    move-object p4, v1

    iget-object p4, p4, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    const/16 p5, 0x1388

    invoke-virtual {p4, p5}, Ljava/util/Random;->nextInt(I)I

    move-result p4

    int-to-long p4, p4

    add-long/2addr p2, p4

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    goto :goto_2a

    :cond_59
    move-object p1, v1

    move-object p2, v1

    iget-wide p2, p2, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    const/4 p4, 0x2

    int-to-long p4, p4

    mul-long/2addr p2, p4

    const p4, 0x2bf20

    int-to-long p4, p4

    invoke-static {p2, p3, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    goto :goto_45

    :cond_6b
    move-object p1, v1

    move-object p2, v1

    iget-wide p2, p2, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    const/16 p4, 0xfa0

    int-to-long p4, p4

    add-long/2addr p2, p4

    const p4, 0xea60

    int-to-long p4, p4

    invoke-static {p2, p3, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    move-object p1, v1

    move-wide p2, v4

    move-object p4, v1

    iget-wide p4, p4, Lcom/mycomy/chat3/MainActivity;->penaltyMs:J

    add-long/2addr p2, p4

    move-object p4, v1

    iget-object p4, p4, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    const/16 p5, 0x1

    invoke-virtual {p4, p5}, Ljava/util/Random;->nextInt(I)I

    move-result p4

    int-to-long p4, p4

    add-long/2addr p2, p4

    iput-wide p2, p1, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    goto :goto_2a
.end method

.method private buildCodeBlock(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .registers 31

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v20

    move-object/from16 v20, v6

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v20, v6

    move-object/from16 v21, v2

    const/16 v22, 0xc

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0xa

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    move-object/from16 v23, v2

    const/16 v24, 0xc

    invoke-direct/range {v23 .. v24}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v23

    move-object/from16 v24, v2

    const/16 v25, 0xc

    invoke-direct/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/view/View;->setPadding(IIII)V

    new-instance v20, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    invoke-direct/range {v21 .. v21}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v7, v20

    move-object/from16 v20, v7

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v20, v7

    move-object/from16 v21, v2

    const/16 v22, 0xa

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v20, v7

    const-string v21, "#0A0A0A"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v20, v7

    move-object/from16 v21, v2

    const/16 v22, 0x1

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    sget v22, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    invoke-virtual/range {v20 .. v22}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object/from16 v20, v6

    move-object/from16 v21, v7

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v20, v2

    invoke-direct/range {v20 .. v20}, Lcom/mycomy/chat3/MainActivity;->getScreenWidth()I

    move-result v20

    move/from16 v0, v20

    int-to-double v0, v0

    move-wide/from16 v20, v0

    const-wide v22, 0x3fec28f5c28f5c29L    # 0.88

    mul-double v20, v20, v22

    move-wide/from16 v0, v20

    double-to-int v0, v0

    move/from16 v20, v0

    move/from16 v8, v20

    new-instance v20, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move/from16 v22, v8

    const/16 v23, -0x2

    invoke-direct/range {v21 .. v23}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v9, v20

    move-object/from16 v20, v9

    move-object/from16 v21, v2

    const/16 v22, 0x4

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move/from16 v0, v21

    move-object/from16 v1, v20

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    move-object/from16 v20, v9

    move-object/from16 v21, v2

    const/16 v22, 0x4

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move/from16 v0, v21

    move-object/from16 v1, v20

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, v20

    move-object/from16 v20, v10

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v20, v10

    const/16 v21, 0x10

    invoke-virtual/range {v20 .. v21}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v11, v20

    move-object/from16 v20, v4

    if-eqz v20, :cond_2d3

    move-object/from16 v20, v4

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v20

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_2d3

    move-object/from16 v20, v4

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v20

    :goto_116
    move-object/from16 v12, v20

    move-object/from16 v20, v11

    move-object/from16 v21, v12

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v11

    sget v21, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v11

    const/16 v21, 0xa

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v11

    sget-object v21, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/16 v22, 0x1

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    sget v20, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v21, 0x15

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_14d

    move-object/from16 v20, v11

    const v21, 0x3dcccccd    # 0.1f

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setLetterSpacing(F)V

    :cond_14d
    new-instance v20, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    const/16 v23, -0x2

    const/high16 v24, 0x3f800000    # 1.0f

    invoke-direct/range {v21 .. v24}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v13, v20

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    move-object/from16 v22, v13

    invoke-virtual/range {v20 .. v22}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v14, v20

    move-object/from16 v20, v14

    const-string v21, "\u0646\u0633\u062e"

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v14

    sget v21, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v14

    const/16 v21, 0xb

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v14

    move-object/from16 v21, v2

    move-object/from16 v0, v21

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    move-object/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v20, v14

    const/16 v21, 0x11

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v20, v14

    move-object/from16 v21, v2

    const/16 v22, 0xa

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x4

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    move-object/from16 v23, v2

    const/16 v24, 0xa

    invoke-direct/range {v23 .. v24}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v23

    move-object/from16 v24, v2

    const/16 v25, 0x4

    invoke-direct/range {v24 .. v25}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v24

    invoke-virtual/range {v20 .. v24}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v20, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    invoke-direct/range {v21 .. v21}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v15, v20

    move-object/from16 v20, v15

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v20, v15

    move-object/from16 v21, v2

    const/16 v22, 0x6

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v20, v15

    const-string v21, "#1E1E1E"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v20, v15

    const/16 v21, 0x1

    sget v22, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    invoke-virtual/range {v20 .. v22}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object/from16 v20, v14

    move-object/from16 v21, v15

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v20, v14

    new-instance v21, Lcom/mycomy/chat3/MainActivity$100000018;

    move-object/from16 v27, v21

    move-object/from16 v21, v27

    move-object/from16 v22, v27

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v25, v14

    invoke-direct/range {v22 .. v25}, Lcom/mycomy/chat3/MainActivity$100000018;-><init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v20, v10

    move-object/from16 v21, v14

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object/from16 v20, v6

    move-object/from16 v21, v10

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/HorizontalScrollView;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    move-object/from16 v16, v20

    move-object/from16 v20, v16

    const/16 v21, 0x0

    move-object/from16 v22, v2

    const/16 v23, 0x8

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-virtual/range {v20 .. v24}, Landroid/view/View;->setPadding(IIII)V

    move-object/from16 v20, v16

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    new-instance v20, Landroid/widget/TextView;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v17, v20

    move-object/from16 v20, v17

    move-object/from16 v21, v3

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v20, v17

    const-string v21, "#D4D4D4"

    invoke-static/range {v21 .. v21}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v21

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v20, v17

    const/16 v21, 0xc

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v20, v17

    sget-object v21, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v20, v17

    const/16 v21, 0x1

    invoke-virtual/range {v20 .. v21}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    move-object/from16 v20, v17

    move-object/from16 v21, v2

    const/16 v22, 0x3

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move/from16 v0, v21

    int-to-float v0, v0

    move/from16 v21, v0

    const/high16 v22, 0x3f800000    # 1.0f

    invoke-virtual/range {v20 .. v22}, Landroid/widget/TextView;->setLineSpacing(FF)V

    move-object/from16 v20, v16

    move-object/from16 v21, v17

    invoke-virtual/range {v20 .. v21}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    move-object/from16 v20, v6

    move-object/from16 v21, v16

    invoke-virtual/range {v20 .. v21}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v20, Landroid/widget/LinearLayout;

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    move-object/from16 v22, v2

    invoke-direct/range {v21 .. v22}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v18, v20

    move-object/from16 v20, v18

    move-object/from16 v21, v6

    move-object/from16 v22, v9

    invoke-virtual/range {v20 .. v22}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v20, v18

    move-object/from16 v2, v20

    return-object v2

    :cond_2d3
    const-string v20, "CODE"

    goto/16 :goto_116
.end method

.method private buildUI()V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v13, Landroid/widget/LinearLayout;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move-object v15, v0

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v2, v13

    move-object v13, v2

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v13, v2

    const/high16 v14, -0x1000000

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v13, Landroid/widget/LinearLayout;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move-object v15, v0

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v3, v13

    move-object v13, v3

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v13, v3

    const/16 v14, 0x11

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v13, v3

    const/high16 v14, -0x1000000

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    move-object v13, v3

    move-object v14, v0

    const/16 v15, 0x10

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v14

    move-object v15, v0

    const/16 v16, 0xe

    invoke-direct/range {v15 .. v16}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v15

    move-object/from16 v16, v0

    const/16 v17, 0x10

    invoke-direct/range {v16 .. v17}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v16

    move-object/from16 v17, v0

    const/16 v18, 0xa

    invoke-direct/range {v17 .. v18}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v17

    invoke-virtual/range {v13 .. v17}, Landroid/view/View;->setPadding(IIII)V

    new-instance v13, Landroid/widget/TextView;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move-object v15, v0

    invoke-direct {v14, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v13

    move-object v13, v4

    const-string v14, ""

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v13, v4

    sget v14, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v13, v4

    const/16 v14, 0x10

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v13, v4

    move-object v14, v0

    iget-object v14, v14, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    const/4 v15, 0x1

    invoke-virtual {v13, v14, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move-object v13, v4

    const/16 v14, 0x11

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    move-object v13, v3

    move-object v14, v4

    invoke-virtual {v13, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v13, v2

    move-object v14, v3

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v19

    const/16 v17, -0x1

    const/16 v18, -0x2

    invoke-direct/range {v16 .. v18}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v13, Landroid/view/View;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move-object v15, v0

    invoke-direct {v14, v15}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v5, v13

    move-object v13, v5

    sget v14, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    move-object v13, v2

    move-object v14, v5

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v19

    const/16 v17, -0x1

    const/16 v18, 0x1

    invoke-direct/range {v16 .. v18}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v13, v0

    new-instance v14, Landroid/widget/ScrollView;

    move-object/from16 v19, v14

    move-object/from16 v14, v19

    move-object/from16 v15, v19

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v14, v13, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    const/high16 v14, -0x1000000

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    const/high16 v14, 0x2000000

    invoke-virtual {v13, v14}, Landroid/view/View;->setScrollBarStyle(I)V

    move-object v13, v0

    new-instance v14, Landroid/widget/LinearLayout;

    move-object/from16 v19, v14

    move-object/from16 v14, v19

    move-object/from16 v15, v19

    move-object/from16 v16, v0

    invoke-direct/range {v15 .. v16}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v14, v13, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    move-object v14, v0

    const/16 v15, 0xc

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v14

    move-object v15, v0

    const/16 v16, 0xe

    invoke-direct/range {v15 .. v16}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v15

    move-object/from16 v16, v0

    const/16 v17, 0xc

    invoke-direct/range {v16 .. v17}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v16

    move-object/from16 v17, v0

    const/16 v18, 0xe

    invoke-direct/range {v17 .. v18}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v17

    invoke-virtual/range {v13 .. v17}, Landroid/view/View;->setPadding(IIII)V

    move-object v13, v0

    iget-object v13, v13, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    move-object v14, v0

    iget-object v14, v14, Lcom/mycomy/chat3/MainActivity;->chatContainer:Landroid/widget/LinearLayout;

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v19, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v19

    const/16 v17, -0x1

    const/16 v18, -0x2

    invoke-direct/range {v16 .. v18}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    const/4 v15, -0x1

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    invoke-direct/range {v14 .. v17}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v6, v13

    move-object v13, v2

    move-object v14, v0

    iget-object v14, v14, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    move-object v15, v6

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v13, Landroid/widget/LinearLayout;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move-object v15, v0

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v13

    move-object v13, v7

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v13, v7

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v13, v7

    const/high16 v14, -0x1000000

    invoke-virtual {v13, v14}, Landroid/view/View;->setBackgroundColor(I)V

    move-object v13, v7

    move-object v14, v0

    const/16 v15, 0xc

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v14

    move-object v15, v0

    const/16 v16, 0xa

    invoke-direct/range {v15 .. v16}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v15

    move-object/from16 v16, v0

    const/16 v17, 0xc

    invoke-direct/range {v16 .. v17}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v16

    move-object/from16 v17, v0

    const/16 v18, 0xe

    invoke-direct/range {v17 .. v18}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v17

    invoke-virtual/range {v13 .. v17}, Landroid/view/View;->setPadding(IIII)V

    move-object v13, v0

    move-object v14, v0

    invoke-direct {v14}, Lcom/mycomy/chat3/MainActivity;->createRoundedInput()Landroid/widget/EditText;

    move-result-object v14

    iput-object v14, v13, Lcom/mycomy/chat3/MainActivity;->etInput:Landroid/widget/EditText;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    const/4 v15, 0x0

    const/16 v16, -0x2

    const/high16 v17, 0x3f800000    # 1.0f

    invoke-direct/range {v14 .. v17}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v8, v13

    move-object v13, v7

    move-object v14, v0

    iget-object v14, v14, Lcom/mycomy/chat3/MainActivity;->etInput:Landroid/widget/EditText;

    move-object v15, v8

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v13, v0

    invoke-direct {v13}, Lcom/mycomy/chat3/MainActivity;->createRoundedSendButton()Landroid/widget/TextView;

    move-result-object v13

    move-object v9, v13

    move-object v13, v0

    const/16 v14, 0x30

    invoke-direct {v13, v14}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v13

    move v10, v13

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v13

    move-object/from16 v13, v19

    move-object/from16 v14, v19

    move v15, v10

    move/from16 v16, v10

    invoke-direct/range {v14 .. v16}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v11, v13

    move-object v13, v11

    move-object v14, v0

    const/16 v15, 0xa

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v13 .. v17}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    move-object v13, v7

    move-object v14, v9

    move-object v15, v11

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v13, v9

    new-instance v14, Lcom/mycomy/chat3/MainActivity$100000008;

    move-object/from16 v19, v14

    move-object/from16 v14, v19

    move-object/from16 v15, v19

    move-object/from16 v16, v0

    move-object/from16 v17, v9

    invoke-direct/range {v15 .. v17}, Lcom/mycomy/chat3/MainActivity$100000008;-><init>(Lcom/mycomy/chat3/MainActivity;Landroid/widget/TextView;)V

    invoke-virtual {v13, v14}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v13, v2

    move-object v14, v7

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v15

    move-object/from16 v15, v19

    move-object/from16 v16, v19

    const/16 v17, -0x1

    const/16 v18, -0x2

    invoke-direct/range {v16 .. v18}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v14, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v13, v0

    move-object v14, v2

    invoke-virtual {v13, v14}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private callAI(Ljava/lang/String;)Ljava/lang/String;
    .registers 54

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move-object/from16 v36, v3

    const-string v37, ""

    move-object/from16 v0, v37

    move-object/from16 v1, v36

    iput-object v0, v1, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    move-object/from16 v36, v3

    const/16 v37, 0x0

    move/from16 v0, v37

    move-object/from16 v1, v36

    iput v0, v1, Lcom/mycomy/chat3/MainActivity;->lastHttpStatus:I

    const/16 v36, 0x0

    check-cast v36, Ljava/net/HttpURLConnection;

    move-object/from16 v6, v36

    const/16 v36, 0x0

    check-cast v36, Ljava/io/OutputStream;

    move-object/from16 v7, v36

    const/16 v36, 0x0

    check-cast v36, Ljava/io/InputStream;

    move-object/from16 v8, v36

    const/16 v36, 0x0

    check-cast v36, Ljava/io/BufferedReader;

    move-object/from16 v9, v36

    :try_start_30
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v14, v36

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v36

    const-wide/16 v38, 0x1

    div-long v36, v36, v38

    move-wide/from16 v15, v36

    move-object/from16 v36, v3

    invoke-direct/range {v36 .. v36}, Lcom/mycomy/chat3/MainActivity;->generateRandomPart()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v17, v36

    new-instance v36, Ljava/lang/StringBuffer;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v37, Ljava/lang/StringBuffer;

    move-object/from16 v51, v37

    move-object/from16 v37, v51

    move-object/from16 v38, v51

    invoke-direct/range {v38 .. v38}, Ljava/lang/StringBuffer;-><init>()V

    move-wide/from16 v38, v15

    invoke-static/range {v38 .. v39}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v38

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    const-string v38, "-"

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v37

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    move-object/from16 v37, v17

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v18, v36

    new-instance v36, Ljava/lang/StringBuffer;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuffer;-><init>()V

    const-string v37, "56Eb8PK6_"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    move-object/from16 v37, v17

    const/16 v38, 0x0

    const/16 v39, 0x8

    invoke-virtual/range {v37 .. v39}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v37

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v19, v36

    new-instance v36, Ljava/lang/StringBuffer;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v37, Ljava/lang/StringBuffer;

    move-object/from16 v51, v37

    move-object/from16 v37, v51

    move-object/from16 v38, v51

    invoke-direct/range {v38 .. v38}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v38, Ljava/lang/StringBuffer;

    move-object/from16 v51, v38

    move-object/from16 v38, v51

    move-object/from16 v39, v51

    invoke-direct/range {v39 .. v39}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v39, Ljava/lang/StringBuffer;

    move-object/from16 v51, v39

    move-object/from16 v39, v51

    move-object/from16 v40, v51

    invoke-direct/range {v40 .. v40}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v40, Ljava/lang/StringBuffer;

    move-object/from16 v51, v40

    move-object/from16 v40, v51

    move-object/from16 v41, v51

    invoke-direct/range {v41 .. v41}, Ljava/lang/StringBuffer;-><init>()V

    const-string v41, "uid="

    invoke-virtual/range {v40 .. v41}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v40

    move-object/from16 v41, v14

    invoke-virtual/range {v40 .. v41}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v40

    invoke-virtual/range {v40 .. v40}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v40

    invoke-virtual/range {v39 .. v40}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v39

    const-string v40, "; si_usr_id="

    invoke-virtual/range {v39 .. v40}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v39

    invoke-virtual/range {v39 .. v39}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v39

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v38

    move-object/from16 v39, v19

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v38

    invoke-virtual/range {v38 .. v38}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v38

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    const-string v38, "; si_ses_id="

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v37

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    move-object/from16 v37, v18

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v20, v36

    const/16 v36, 0x3

    move/from16 v0, v36

    new-array v0, v0, [Ljava/lang/String;

    move-object/from16 v36, v0

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    const/16 v38, 0x0

    const-string v39, "Mozilla/5.0 (Linux; Android 12; SM-A125F Build/SP1A.210812.016; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/157.0.8103.50 Mobile Safari/537.36"

    aput-object v39, v37, v38

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    const/16 v38, 0x1

    const-string v39, "Mozilla/5.0 (Linux; Android 13; SM-A225F Build/TP1A.220624.014; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/158.0.8200.60 Mobile Safari/537.36"

    aput-object v39, v37, v38

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    const/16 v38, 0x2

    const-string v39, "Mozilla/5.0 (Linux; Android 14; SM-G991B Build/UP1A.231005.007; wv) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/159.0.8300.40 Mobile Safari/537.36"

    aput-object v39, v37, v38

    move-object/from16 v21, v36

    move-object/from16 v36, v21

    move-object/from16 v37, v3

    move-object/from16 v0, v37

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    move-object/from16 v37, v0

    move-object/from16 v38, v21

    move-object/from16 v0, v38

    array-length v0, v0

    move/from16 v38, v0

    invoke-virtual/range {v37 .. v38}, Ljava/util/Random;->nextInt(I)I

    move-result v37

    aget-object v36, v36, v37

    move-object/from16 v22, v36

    new-instance v36, Ljava/net/URL;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    const-string v38, "https://aiwithnorestrictions.com/api/dispatch"

    invoke-direct/range {v37 .. v38}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object/from16 v23, v36

    move-object/from16 v36, v23

    invoke-virtual/range {v36 .. v36}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v36

    check-cast v36, Ljava/net/HttpURLConnection;

    move-object/from16 v6, v36

    move-object/from16 v36, v6

    move-object/from16 v0, v36

    instance-of v0, v0, Ljavax/net/ssl/HttpsURLConnection;

    move/from16 v36, v0

    if-eqz v36, :cond_1aa

    move-object/from16 v36, v6

    check-cast v36, Ljavax/net/ssl/HttpsURLConnection;

    new-instance v37, Lcom/mycomy/chat3/MainActivity$100000012;

    move-object/from16 v51, v37

    move-object/from16 v37, v51

    move-object/from16 v38, v51

    move-object/from16 v39, v3

    invoke-direct/range {v38 .. v39}, Lcom/mycomy/chat3/MainActivity$100000012;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    invoke-virtual/range {v36 .. v37}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_1aa
    move-object/from16 v36, v6

    const-string v37, "POST"

    invoke-virtual/range {v36 .. v37}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    move-object/from16 v36, v6

    const/16 v37, 0x1

    invoke-virtual/range {v36 .. v37}, Ljava/net/URLConnection;->setDoOutput(Z)V

    move-object/from16 v36, v6

    const/16 v37, 0x0

    invoke-virtual/range {v36 .. v37}, Ljava/net/URLConnection;->setUseCaches(Z)V

    move-object/from16 v36, v6

    const/16 v37, 0x4e20

    invoke-virtual/range {v36 .. v37}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    move-object/from16 v36, v6

    const v37, 0x15f90

    invoke-virtual/range {v36 .. v37}, Ljava/net/URLConnection;->setReadTimeout(I)V

    move-object/from16 v36, v6

    const-string v37, "Content-Type"

    const-string v38, "application/json"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "Accept"

    const-string v38, "text/event-stream, application/json"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "Accept-Encoding"

    const-string v38, "gzip, deflate"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "Cache-Control"

    const-string v38, "no-cache"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "Connection"

    const-string v38, "keep-alive"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "User-Agent"

    move-object/from16 v38, v22

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-ch-ua-platform"

    const-string v38, "\"Android\""

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-ch-ua"

    const-string v38, "\"Not-A.Brand\";v=\"99\", \"Android WebView\";v=\"157\", \"Chromium\";v=\"157\""

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-ch-ua-mobile"

    const-string v38, "?1"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "origin"

    const-string v38, "https://aiwithnorestrictions.com"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "x-requested-with"

    const-string v38, "privacy.explorer.fast.safe.browser"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-fetch-site"

    const-string v38, "same-origin"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-fetch-mode"

    const-string v38, "cors"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "sec-fetch-dest"

    const-string v38, "empty"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "referer"

    const-string v38, "https://aiwithnorestrictions.com/ar/chat"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "accept-language"

    const-string v38, "ar-AE,ar;q=0.9,en-US;q=0.7,en;q=0.6"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "priority"

    const-string v38, "u=1, i"

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v36, v6

    const-string v37, "Cookie"

    move-object/from16 v38, v20

    invoke-virtual/range {v36 .. v38}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v36, Ljava/lang/StringBuffer;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v37, Ljava/lang/StringBuffer;

    move-object/from16 v51, v37

    move-object/from16 v37, v51

    move-object/from16 v38, v51

    invoke-direct/range {v38 .. v38}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v38, Ljava/lang/StringBuffer;

    move-object/from16 v51, v38

    move-object/from16 v38, v51

    move-object/from16 v39, v51

    invoke-direct/range {v39 .. v39}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v39, Ljava/lang/StringBuffer;

    move-object/from16 v51, v39

    move-object/from16 v39, v51

    move-object/from16 v40, v51

    invoke-direct/range {v40 .. v40}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v40, Ljava/lang/StringBuffer;

    move-object/from16 v51, v40

    move-object/from16 v40, v51

    move-object/from16 v41, v51

    invoke-direct/range {v41 .. v41}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v41, Ljava/lang/StringBuffer;

    move-object/from16 v51, v41

    move-object/from16 v41, v51

    move-object/from16 v42, v51

    invoke-direct/range {v42 .. v42}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v42, Ljava/lang/StringBuffer;

    move-object/from16 v51, v42

    move-object/from16 v42, v51

    move-object/from16 v43, v51

    invoke-direct/range {v43 .. v43}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v43, Ljava/lang/StringBuffer;

    move-object/from16 v51, v43

    move-object/from16 v43, v51

    move-object/from16 v44, v51

    invoke-direct/range {v44 .. v44}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v44, Ljava/lang/StringBuffer;

    move-object/from16 v51, v44

    move-object/from16 v44, v51

    move-object/from16 v45, v51

    invoke-direct/range {v45 .. v45}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v45, Ljava/lang/StringBuffer;

    move-object/from16 v51, v45

    move-object/from16 v45, v51

    move-object/from16 v46, v51

    invoke-direct/range {v46 .. v46}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v46, Ljava/lang/StringBuffer;

    move-object/from16 v51, v46

    move-object/from16 v46, v51

    move-object/from16 v47, v51

    invoke-direct/range {v47 .. v47}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v47, Ljava/lang/StringBuffer;

    move-object/from16 v51, v47

    move-object/from16 v47, v51

    move-object/from16 v48, v51

    invoke-direct/range {v48 .. v48}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v48, Ljava/lang/StringBuffer;

    move-object/from16 v51, v48

    move-object/from16 v48, v51

    move-object/from16 v49, v51

    invoke-direct/range {v49 .. v49}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v49, Ljava/lang/StringBuffer;

    move-object/from16 v51, v49

    move-object/from16 v49, v51

    move-object/from16 v50, v51

    invoke-direct/range {v50 .. v50}, Ljava/lang/StringBuffer;-><init>()V

    const-string v50, "{"

    invoke-virtual/range {v49 .. v50}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v49

    const-string v50, "\"user_input\":"

    invoke-virtual/range {v49 .. v50}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v49

    invoke-virtual/range {v49 .. v49}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v49

    invoke-virtual/range {v48 .. v49}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v48

    move-object/from16 v49, v3

    move-object/from16 v50, v4

    invoke-direct/range {v49 .. v50}, Lcom/mycomy/chat3/MainActivity;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v49

    invoke-virtual/range {v48 .. v49}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v48

    invoke-virtual/range {v48 .. v48}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v48

    invoke-virtual/range {v47 .. v48}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v47

    const-string v48, ","

    invoke-virtual/range {v47 .. v48}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v47

    invoke-virtual/range {v47 .. v47}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v47

    invoke-virtual/range {v46 .. v47}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v46

    const-string v47, "\"mode\":\"usual\","

    invoke-virtual/range {v46 .. v47}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v46

    invoke-virtual/range {v46 .. v46}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v46

    invoke-virtual/range {v45 .. v46}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v45

    const-string v46, "\"model\":\"C\","

    invoke-virtual/range {v45 .. v46}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v45

    invoke-virtual/range {v45 .. v45}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v45

    invoke-virtual/range {v44 .. v45}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v44

    const-string v45, "\"persona\":\"normal\","

    invoke-virtual/range {v44 .. v45}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v44

    invoke-virtual/range {v44 .. v44}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v44

    invoke-virtual/range {v43 .. v44}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v43

    const-string v44, "\"max_turns\":6,"

    invoke-virtual/range {v43 .. v44}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v43

    invoke-virtual/range {v43 .. v43}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v43

    invoke-virtual/range {v42 .. v43}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v42

    const-string v43, "\"chat_id\":null,"

    invoke-virtual/range {v42 .. v43}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v42

    invoke-virtual/range {v42 .. v42}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v42

    invoke-virtual/range {v41 .. v42}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v41

    const-string v42, "\"attachments\":[],"

    invoke-virtual/range {v41 .. v42}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v41

    invoke-virtual/range {v41 .. v41}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v41

    invoke-virtual/range {v40 .. v41}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v40

    const-string v41, "\"regenerate\":false,"

    invoke-virtual/range {v40 .. v41}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v40

    invoke-virtual/range {v40 .. v40}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v40

    invoke-virtual/range {v39 .. v40}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v39

    const-string v40, "\"edit\":false,"

    invoke-virtual/range {v39 .. v40}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v39

    invoke-virtual/range {v39 .. v39}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v39

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v38

    const-string v39, "\"edit_mid\":null,"

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v38

    invoke-virtual/range {v38 .. v38}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v38

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    const-string v38, "\"via\":\"typed\""

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v37

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    const-string v37, "}"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v24, v36

    move-object/from16 v36, v6

    invoke-virtual/range {v36 .. v36}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v36

    move-object/from16 v7, v36

    move-object/from16 v36, v7

    move-object/from16 v37, v24

    const-string v38, "UTF-8"

    invoke-virtual/range {v37 .. v38}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v37

    invoke-virtual/range {v36 .. v37}, Ljava/io/OutputStream;->write([B)V

    move-object/from16 v36, v7

    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->flush()V

    move-object/from16 v36, v6

    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v36

    move/from16 v25, v36

    move-object/from16 v36, v3

    move/from16 v37, v25

    move/from16 v0, v37

    move-object/from16 v1, v36

    iput v0, v1, Lcom/mycomy/chat3/MainActivity;->lastHttpStatus:I

    move/from16 v36, v25

    const/16 v37, 0xc8

    move/from16 v0, v36

    move/from16 v1, v37

    if-eq v0, v1, :cond_470

    move-object/from16 v36, v3

    new-instance v37, Ljava/lang/StringBuffer;

    move-object/from16 v51, v37

    move-object/from16 v37, v51

    move-object/from16 v38, v51

    invoke-direct/range {v38 .. v38}, Ljava/lang/StringBuffer;-><init>()V

    const-string v38, "HTTP "

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v37

    move/from16 v38, v25

    invoke-virtual/range {v37 .. v38}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v37

    move-object/from16 v0, v37

    move-object/from16 v1, v36

    iput-object v0, v1, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    const/16 v36, 0x0

    check-cast v36, Ljava/lang/String;
    :try_end_435
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_435} :catch_6b1
    .catchall {:try_start_30 .. :try_end_435} :catchall_706

    move-object/from16 v12, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_440

    move-object/from16 v36, v9

    :try_start_43d
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_440
    .catch Ljava/lang/Exception; {:try_start_43d .. :try_end_440} :catch_460
    .catchall {:try_start_43d .. :try_end_440} :catchall_706

    :cond_440
    :goto_440
    move-object/from16 v36, v8

    if-eqz v36, :cond_449

    move-object/from16 v36, v8

    :try_start_446
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_449
    .catch Ljava/lang/Exception; {:try_start_446 .. :try_end_449} :catch_464
    .catchall {:try_start_446 .. :try_end_449} :catchall_706

    :cond_449
    :goto_449
    move-object/from16 v36, v7

    if-eqz v36, :cond_452

    move-object/from16 v36, v7

    :try_start_44f
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_452
    .catch Ljava/lang/Exception; {:try_start_44f .. :try_end_452} :catch_468
    .catchall {:try_start_44f .. :try_end_452} :catchall_706

    :cond_452
    :goto_452
    move-object/from16 v36, v6

    if-eqz v36, :cond_45b

    move-object/from16 v36, v6

    :try_start_458
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_45b
    .catch Ljava/lang/Exception; {:try_start_458 .. :try_end_45b} :catch_46c
    .catchall {:try_start_458 .. :try_end_45b} :catchall_706

    :cond_45b
    :goto_45b
    move-object/from16 v36, v12

    move-object/from16 v3, v36

    :goto_45f
    return-object v3

    :catch_460
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_440

    :catch_464
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_449

    :catch_468
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_452

    :catch_46c
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_45b

    :cond_470
    move-object/from16 v36, v6

    :try_start_472
    invoke-virtual/range {v36 .. v36}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v36

    move-object/from16 v8, v36

    move-object/from16 v36, v6

    invoke-virtual/range {v36 .. v36}, Ljava/net/URLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v26, v36

    move-object/from16 v36, v26

    if-eqz v36, :cond_4a7

    move-object/from16 v36, v26

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v36

    const-string v37, "gzip"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-lt v0, v1, :cond_4a7

    new-instance v36, Ljava/util/zip/GZIPInputStream;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    move-object/from16 v38, v8

    invoke-direct/range {v37 .. v38}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v8, v36

    :cond_4a7
    new-instance v36, Ljava/io/BufferedReader;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    new-instance v38, Ljava/io/InputStreamReader;

    move-object/from16 v51, v38

    move-object/from16 v38, v51

    move-object/from16 v39, v51

    move-object/from16 v40, v8

    const-string v41, "UTF-8"

    invoke-direct/range {v39 .. v41}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct/range {v37 .. v38}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object/from16 v9, v36

    new-instance v36, Ljava/lang/StringBuilder;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v27, v36

    new-instance v36, Ljava/lang/StringBuilder;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    invoke-direct/range {v37 .. v37}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v28, v36

    :goto_4dd
    move-object/from16 v36, v9

    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    move-object/from16 v29, v37

    if-nez v36, :cond_535

    :goto_4ed
    move-object/from16 v36, v27

    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v30, v36

    move-object/from16 v36, v30

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I
    :try_end_4fe
    .catch Ljava/lang/Exception; {:try_start_472 .. :try_end_4fe} :catch_6b1
    .catchall {:try_start_472 .. :try_end_4fe} :catchall_706

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-le v0, v1, :cond_5ff

    move-object/from16 v36, v30

    move-object/from16 v12, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_514

    move-object/from16 v36, v9

    :try_start_511
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_514
    .catch Ljava/lang/Exception; {:try_start_511 .. :try_end_514} :catch_5eb
    .catchall {:try_start_511 .. :try_end_514} :catchall_706

    :cond_514
    :goto_514
    move-object/from16 v36, v8

    if-eqz v36, :cond_51d

    move-object/from16 v36, v8

    :try_start_51a
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_51d
    .catch Ljava/lang/Exception; {:try_start_51a .. :try_end_51d} :catch_5f0
    .catchall {:try_start_51a .. :try_end_51d} :catchall_706

    :cond_51d
    :goto_51d
    move-object/from16 v36, v7

    if-eqz v36, :cond_526

    move-object/from16 v36, v7

    :try_start_523
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_526
    .catch Ljava/lang/Exception; {:try_start_523 .. :try_end_526} :catch_5f5
    .catchall {:try_start_523 .. :try_end_526} :catchall_706

    :cond_526
    :goto_526
    move-object/from16 v36, v6

    if-eqz v36, :cond_52f

    move-object/from16 v36, v6

    :try_start_52c
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_52f
    .catch Ljava/lang/Exception; {:try_start_52c .. :try_end_52f} :catch_5fa
    .catchall {:try_start_52c .. :try_end_52f} :catchall_706

    :cond_52f
    :goto_52f
    move-object/from16 v36, v12

    move-object/from16 v3, v36

    goto/16 :goto_45f

    :cond_535
    move-object/from16 v36, v28

    move-object/from16 v37, v29

    :try_start_539
    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v36

    const/16 v37, 0xa

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v36

    move-object/from16 v36, v29

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-ne v0, v1, :cond_552

    goto :goto_4dd

    :cond_552
    move-object/from16 v36, v29

    const-string v37, "data:"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v36

    if-nez v36, :cond_55d

    goto :goto_4dd

    :cond_55d
    move-object/from16 v36, v29

    const/16 v37, 0x5

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v30, v36

    move-object/from16 v36, v30

    const-string v37, "[DONE]"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    if-eqz v36, :cond_577

    goto/16 :goto_4ed

    :cond_577
    move-object/from16 v36, v30

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I
    :try_end_57c
    .catch Ljava/lang/Exception; {:try_start_539 .. :try_end_57c} :catch_6b1
    .catchall {:try_start_539 .. :try_end_57c} :catchall_706

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-ne v0, v1, :cond_587

    goto/16 :goto_4dd

    :cond_587
    :try_start_587
    new-instance v36, Lorg/json/JSONObject;

    move-object/from16 v51, v36

    move-object/from16 v36, v51

    move-object/from16 v37, v51

    move-object/from16 v38, v30

    invoke-direct/range {v37 .. v38}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v31, v36

    move-object/from16 v36, v31

    const-string v37, "type"

    const-string v38, ""

    invoke-virtual/range {v36 .. v38}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v32, v36

    move-object/from16 v36, v32

    const-string v37, "delta"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    if-eqz v36, :cond_5d0

    move-object/from16 v36, v31

    const-string v37, "chunk"

    const-string v38, ""

    invoke-virtual/range {v36 .. v38}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v36

    move-object/from16 v33, v36

    move-object/from16 v36, v33

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-le v0, v1, :cond_5ce

    move-object/from16 v36, v27

    move-object/from16 v37, v33

    invoke-virtual/range {v36 .. v37}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v36

    :cond_5ce
    goto/16 :goto_4dd

    :cond_5d0
    move-object/from16 v36, v32

    const-string v37, "done"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v36

    if-nez v36, :cond_5e4

    move-object/from16 v36, v32

    const-string v37, "end"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_5e1
    .catch Ljava/lang/Exception; {:try_start_587 .. :try_end_5e1} :catch_5e6
    .catchall {:try_start_587 .. :try_end_5e1} :catchall_706

    move-result v36

    if-eqz v36, :cond_5ce

    :cond_5e4
    goto/16 :goto_4ed

    :catch_5e6
    move-exception v36

    move-object/from16 v31, v36

    goto/16 :goto_4dd

    :catch_5eb
    move-exception v36

    move-object/from16 v34, v36

    goto/16 :goto_514

    :catch_5f0
    move-exception v36

    move-object/from16 v34, v36

    goto/16 :goto_51d

    :catch_5f5
    move-exception v36

    move-object/from16 v34, v36

    goto/16 :goto_526

    :catch_5fa
    move-exception v36

    move-object/from16 v34, v36

    goto/16 :goto_52f

    :cond_5ff
    move-object/from16 v36, v28

    :try_start_601
    invoke-virtual/range {v36 .. v36}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v36

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v36

    move-object/from16 v31, v36

    move-object/from16 v36, v31

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-le v0, v1, :cond_667

    move-object/from16 v36, v31

    const-string v37, "data:"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    :try_end_620
    .catch Ljava/lang/Exception; {:try_start_601 .. :try_end_620} :catch_6b1
    .catchall {:try_start_601 .. :try_end_620} :catchall_706

    move-result v36

    const/16 v37, 0x0

    move/from16 v0, v36

    move/from16 v1, v37

    if-ge v0, v1, :cond_667

    move-object/from16 v36, v31

    move-object/from16 v12, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_636

    move-object/from16 v36, v9

    :try_start_633
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_636
    .catch Ljava/lang/Exception; {:try_start_633 .. :try_end_636} :catch_657
    .catchall {:try_start_633 .. :try_end_636} :catchall_706

    :cond_636
    :goto_636
    move-object/from16 v36, v8

    if-eqz v36, :cond_63f

    move-object/from16 v36, v8

    :try_start_63c
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_63f
    .catch Ljava/lang/Exception; {:try_start_63c .. :try_end_63f} :catch_65b
    .catchall {:try_start_63c .. :try_end_63f} :catchall_706

    :cond_63f
    :goto_63f
    move-object/from16 v36, v7

    if-eqz v36, :cond_648

    move-object/from16 v36, v7

    :try_start_645
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_648
    .catch Ljava/lang/Exception; {:try_start_645 .. :try_end_648} :catch_65f
    .catchall {:try_start_645 .. :try_end_648} :catchall_706

    :cond_648
    :goto_648
    move-object/from16 v36, v6

    if-eqz v36, :cond_651

    move-object/from16 v36, v6

    :try_start_64e
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_651
    .catch Ljava/lang/Exception; {:try_start_64e .. :try_end_651} :catch_663
    .catchall {:try_start_64e .. :try_end_651} :catchall_706

    :cond_651
    :goto_651
    move-object/from16 v36, v12

    move-object/from16 v3, v36

    goto/16 :goto_45f

    :catch_657
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_636

    :catch_65b
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_63f

    :catch_65f
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_648

    :catch_663
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_651

    :cond_667
    move-object/from16 v36, v3

    :try_start_669
    const-string v37, "Empty response"

    move-object/from16 v0, v37

    move-object/from16 v1, v36

    iput-object v0, v1, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    const/16 v36, 0x0

    check-cast v36, Ljava/lang/String;
    :try_end_675
    .catch Ljava/lang/Exception; {:try_start_669 .. :try_end_675} :catch_6b1
    .catchall {:try_start_669 .. :try_end_675} :catchall_706

    move-object/from16 v12, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_680

    move-object/from16 v36, v9

    :try_start_67d
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_680
    .catch Ljava/lang/Exception; {:try_start_67d .. :try_end_680} :catch_6a1
    .catchall {:try_start_67d .. :try_end_680} :catchall_706

    :cond_680
    :goto_680
    move-object/from16 v36, v8

    if-eqz v36, :cond_689

    move-object/from16 v36, v8

    :try_start_686
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_689
    .catch Ljava/lang/Exception; {:try_start_686 .. :try_end_689} :catch_6a5
    .catchall {:try_start_686 .. :try_end_689} :catchall_706

    :cond_689
    :goto_689
    move-object/from16 v36, v7

    if-eqz v36, :cond_692

    move-object/from16 v36, v7

    :try_start_68f
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_692
    .catch Ljava/lang/Exception; {:try_start_68f .. :try_end_692} :catch_6a9
    .catchall {:try_start_68f .. :try_end_692} :catchall_706

    :cond_692
    :goto_692
    move-object/from16 v36, v6

    if-eqz v36, :cond_69b

    move-object/from16 v36, v6

    :try_start_698
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_69b
    .catch Ljava/lang/Exception; {:try_start_698 .. :try_end_69b} :catch_6ad
    .catchall {:try_start_698 .. :try_end_69b} :catchall_706

    :cond_69b
    :goto_69b
    move-object/from16 v36, v12

    move-object/from16 v3, v36

    goto/16 :goto_45f

    :catch_6a1
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_680

    :catch_6a5
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_689

    :catch_6a9
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_692

    :catch_6ad
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_69b

    :catch_6b1
    move-exception v36

    move-object/from16 v14, v36

    move-object/from16 v36, v3

    move-object/from16 v37, v14

    :try_start_6b8
    invoke-virtual/range {v37 .. v37}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v37

    move-object/from16 v0, v37

    move-object/from16 v1, v36

    iput-object v0, v1, Lcom/mycomy/chat3/MainActivity;->lastError:Ljava/lang/String;

    const/16 v36, 0x0

    check-cast v36, Ljava/lang/String;
    :try_end_6ca
    .catchall {:try_start_6b8 .. :try_end_6ca} :catchall_706

    move-object/from16 v12, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_6d5

    move-object/from16 v36, v9

    :try_start_6d2
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_6d5
    .catch Ljava/lang/Exception; {:try_start_6d2 .. :try_end_6d5} :catch_6f6
    .catchall {:try_start_6d2 .. :try_end_6d5} :catchall_706

    :cond_6d5
    :goto_6d5
    move-object/from16 v36, v8

    if-eqz v36, :cond_6de

    move-object/from16 v36, v8

    :try_start_6db
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_6de
    .catch Ljava/lang/Exception; {:try_start_6db .. :try_end_6de} :catch_6fa
    .catchall {:try_start_6db .. :try_end_6de} :catchall_706

    :cond_6de
    :goto_6de
    move-object/from16 v36, v7

    if-eqz v36, :cond_6e7

    move-object/from16 v36, v7

    :try_start_6e4
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_6e7
    .catch Ljava/lang/Exception; {:try_start_6e4 .. :try_end_6e7} :catch_6fe
    .catchall {:try_start_6e4 .. :try_end_6e7} :catchall_706

    :cond_6e7
    :goto_6e7
    move-object/from16 v36, v6

    if-eqz v36, :cond_6f0

    move-object/from16 v36, v6

    :try_start_6ed
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_6f0
    .catch Ljava/lang/Exception; {:try_start_6ed .. :try_end_6f0} :catch_702
    .catchall {:try_start_6ed .. :try_end_6f0} :catchall_706

    :cond_6f0
    :goto_6f0
    move-object/from16 v36, v12

    move-object/from16 v3, v36

    goto/16 :goto_45f

    :catch_6f6
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_6d5

    :catch_6fa
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_6de

    :catch_6fe
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_6e7

    :catch_702
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_6f0

    :catchall_706
    move-exception v36

    move-object/from16 v10, v36

    move-object/from16 v36, v9

    if-eqz v36, :cond_712

    move-object/from16 v36, v9

    :try_start_70f
    invoke-virtual/range {v36 .. v36}, Ljava/io/BufferedReader;->close()V
    :try_end_712
    .catch Ljava/lang/Exception; {:try_start_70f .. :try_end_712} :catch_730

    :cond_712
    :goto_712
    move-object/from16 v36, v8

    if-eqz v36, :cond_71b

    move-object/from16 v36, v8

    :try_start_718
    invoke-virtual/range {v36 .. v36}, Ljava/io/InputStream;->close()V
    :try_end_71b
    .catch Ljava/lang/Exception; {:try_start_718 .. :try_end_71b} :catch_734

    :cond_71b
    :goto_71b
    move-object/from16 v36, v7

    if-eqz v36, :cond_724

    move-object/from16 v36, v7

    :try_start_721
    invoke-virtual/range {v36 .. v36}, Ljava/io/OutputStream;->close()V
    :try_end_724
    .catch Ljava/lang/Exception; {:try_start_721 .. :try_end_724} :catch_738

    :cond_724
    :goto_724
    move-object/from16 v36, v6

    if-eqz v36, :cond_72d

    move-object/from16 v36, v6

    :try_start_72a
    invoke-virtual/range {v36 .. v36}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_72d
    .catch Ljava/lang/Exception; {:try_start_72a .. :try_end_72d} :catch_73c

    :cond_72d
    :goto_72d
    move-object/from16 v36, v10

    throw v36

    :catch_730
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_712

    :catch_734
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_71b

    :catch_738
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_724

    :catch_73c
    move-exception v36

    move-object/from16 v34, v36

    goto :goto_72d
.end method

.method private createBubbleText(Ljava/lang/String;Z)Landroid/widget/TextView;
    .registers 17

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    new-instance v7, Landroid/widget/TextView;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v7

    move-object v7, v4

    move-object v8, v1

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v4

    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v7, v4

    const/16 v8, 0xe

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v7, v4

    move-object v8, v0

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object v7, v4

    move-object v8, v0

    const/16 v9, 0xe

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    move-object v9, v0

    const/16 v10, 0xa

    invoke-direct {v9, v10}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v9

    move-object v10, v0

    const/16 v11, 0xe

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    move-object v11, v0

    const/16 v12, 0xa

    invoke-direct {v11, v12}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v7, v4

    move-object v8, v0

    invoke-direct {v8}, Lcom/mycomy/chat3/MainActivity;->getScreenWidth()I

    move-result v8

    int-to-double v8, v8

    const-wide v10, 0x3feb333333333333L    # 0.85

    mul-double/2addr v8, v10

    double-to-int v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxWidth(I)V

    move-object v7, v4

    move-object v8, v0

    const/4 v9, 0x2

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    move-object v13, v7

    move-object v7, v13

    move-object v8, v13

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v5, v7

    move-object v7, v5

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v7, v5

    move-object v8, v0

    const/16 v9, 0x10

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object v7, v5

    move v8, v2

    if-eqz v8, :cond_90

    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_U:I

    :goto_85
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v7, v4

    move-object v8, v5

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object v7, v4

    move-object v0, v7

    return-object v0

    :cond_90
    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_AI:I

    goto :goto_85
.end method

.method private createLoadingIndicator()Landroid/view/View;
    .registers 18

    move-object/from16 v0, p0

    new-instance v9, Landroid/widget/LinearLayout;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v2, v9

    move-object v9, v2

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v9, v2

    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v9, v2

    move-object v10, v0

    const/16 v11, 0xe

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    move-object v11, v0

    const/16 v12, 0xc

    invoke-direct {v11, v12}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v11

    move-object v12, v0

    const/16 v13, 0xe

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    move-object v13, v0

    const/16 v14, 0xc

    invoke-direct {v13, v14}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/view/View;->setPadding(IIII)V

    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    invoke-direct {v10}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v3, v9

    move-object v9, v3

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v9, v3

    move-object v10, v0

    const/16 v11, 0x10

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object v9, v3

    sget v10, Lcom/mycomy/chat3/MainActivity;->COLOR_BUBBLE_AI:I

    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v9, v2

    move-object v10, v3

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v9

    move-object v9, v4

    const-string v10, "\u25cf"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v9, v4

    const/16 v10, 0x10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v9, v4

    sget v10, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v9, v4

    move-object v10, v0

    const/4 v11, 0x2

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x2

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v5, v9

    move-object v9, v5

    const-string v10, "\u25cf"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v9, v5

    const/16 v10, 0x10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v9, v5

    sget v10, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v9, v5

    move-object v10, v0

    const/4 v11, 0x2

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x2

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v9, Landroid/widget/TextView;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v6, v9

    move-object v9, v6

    const-string v10, "\u25cf"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v9, v6

    const/16 v10, 0x10

    int-to-float v10, v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v9, v6

    sget v10, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v9, v6

    move-object v10, v0

    const/4 v11, 0x2

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    move-object v12, v0

    const/4 v13, 0x2

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v9, v2

    move-object v10, v4

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v9, v2

    move-object v10, v5

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v9, v2

    move-object v10, v6

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v9, Lcom/mycomy/chat3/MainActivity$100000015;

    move-object/from16 v16, v9

    move-object/from16 v9, v16

    move-object/from16 v10, v16

    move-object v11, v0

    move-object v12, v2

    move-object v13, v4

    move-object v14, v5

    move-object v15, v6

    invoke-direct/range {v10 .. v15}, Lcom/mycomy/chat3/MainActivity$100000015;-><init>(Lcom/mycomy/chat3/MainActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object v7, v9

    move-object v9, v2

    new-instance v10, Lcom/mycomy/chat3/MainActivity$100000016;

    move-object/from16 v16, v10

    move-object/from16 v10, v16

    move-object/from16 v11, v16

    move-object v12, v0

    move-object v13, v2

    move-object v14, v7

    invoke-direct {v11, v12, v13, v14}, Lcom/mycomy/chat3/MainActivity$100000016;-><init>(Lcom/mycomy/chat3/MainActivity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v9, v0

    iget-object v9, v9, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    move-object v10, v2

    invoke-virtual {v10}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Runnable;

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v9

    move-object v9, v2

    move-object v0, v9

    return-object v0
.end method

.method private createRoundedInput()Landroid/widget/EditText;
    .registers 13

    move-object v0, p0

    new-instance v5, Landroid/widget/EditText;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    move-object v7, v0

    invoke-direct {v6, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v2, v5

    move-object v5, v2

    const-string v6, "\u0627\u0643\u062a\u0628 \u0633\u0624\u0627\u0644\u0643..."

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    move-object v5, v2

    sget v6, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setHintTextColor(I)V

    move-object v5, v2

    sget v6, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v5, v2

    const/16 v6, 0xe

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v5, v2

    move-object v6, v0

    iget-object v6, v6, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object v5, v2

    move-object v6, v0

    const/16 v7, 0x10

    invoke-direct {v6, v7}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v6

    move-object v7, v0

    const/16 v8, 0xe

    invoke-direct {v7, v8}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v7

    move-object v8, v0

    const/16 v9, 0x10

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v8

    move-object v9, v0

    const/16 v10, 0xe

    invoke-direct {v9, v10}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object v5, v2

    const v6, 0x24001

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setInputType(I)V

    move-object v5, v2

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    move-object v5, v2

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    move-object v11, v5

    move-object v5, v11

    move-object v6, v11

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v3, v5

    move-object v5, v3

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v5, v3

    move-object v6, v0

    const/16 v7, 0x18

    invoke-direct {v6, v7}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object v5, v3

    sget v6, Lcom/mycomy/chat3/MainActivity;->COLOR_INPUT_BG:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v5, v3

    move-object v6, v0

    const/4 v7, 0x1

    invoke-direct {v6, v7}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v6

    sget v7, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object v5, v2

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object v5, v2

    move-object v0, v5

    return-object v0
.end method

.method private createRoundedSendButton()Landroid/widget/TextView;
    .registers 14

    move-object v0, p0

    new-instance v7, Landroid/widget/TextView;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    move-object v9, v0

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v2, v7

    move-object v7, v2

    const-string v8, "\u279c"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v7, v2

    const/high16 v8, -0x1000000

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    move-object v7, v2

    const/16 v8, 0x14

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    move-object v7, v2

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object v7, v2

    const/16 v8, 0x11

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v3, v7

    move-object v7, v3

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v7, v3

    sget v8, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x15

    if-lt v7, v8, :cond_61

    new-instance v7, Landroid/graphics/drawable/RippleDrawable;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    const-string v9, "#66FFFFFF"

    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    move-object v10, v3

    move-object v11, v3

    invoke-direct {v8, v9, v10, v11}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object v4, v7

    move-object v7, v2

    move-object v8, v4

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_5e
    move-object v7, v2

    move-object v0, v7

    return-object v0

    :cond_61
    new-instance v7, Landroid/graphics/drawable/StateListDrawable;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    move-object v4, v7

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    move-object v12, v7

    move-object v7, v12

    move-object v8, v12

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object v5, v7

    move-object v7, v5

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object v7, v5

    const-string v8, "#81D4FA"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object v7, v4

    const/4 v8, 0x1

    new-array v8, v8, [I

    move-object v12, v8

    move-object v8, v12

    move-object v9, v12

    const/4 v10, 0x0

    const v11, 0x10100a7

    aput v11, v9, v10

    move-object v9, v5

    invoke-virtual {v7, v8, v9}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    move-object v7, v4

    const/4 v8, 0x0

    new-array v8, v8, [I

    move-object v9, v3

    invoke-virtual {v7, v8, v9}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    move-object v7, v2

    move-object v8, v4

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_5e
.end method

.method private detectAutoCode(Ljava/lang/String;)[I
    .registers 30

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v20, v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v5, v20

    move-object/from16 v20, v5

    const-string v21, "<?xml"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v6, v20

    move/from16 v20, v6

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_77

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move/from16 v22, v6

    const/16 v23, 0x3c

    const/16 v24, 0x3e

    invoke-direct/range {v20 .. v24}, Lcom/mycomy/chat3/MainActivity;->findBalancedClose(Ljava/lang/String;ICC)I

    move-result v20

    move/from16 v7, v20

    move/from16 v20, v7

    move/from16 v21, v6

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_77

    move/from16 v20, v7

    move/from16 v21, v6

    sub-int v20, v20, v21

    const/16 v21, 0x1e

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_77

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    move/from16 v23, v6

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x1

    move/from16 v23, v7

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x2

    const/16 v23, 0x1

    aput v23, v21, v22

    move-object/from16 v2, v20

    :goto_76
    return-object v2

    :cond_77
    move-object/from16 v20, v5

    const-string v21, "<?php"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v7, v20

    move/from16 v20, v7

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_f3

    move-object/from16 v20, v3

    const-string v21, "?>"

    move/from16 v22, v7

    const/16 v23, 0x5

    add-int/lit8 v22, v22, 0x5

    invoke-virtual/range {v20 .. v22}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v20

    move/from16 v8, v20

    move/from16 v20, v8

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_ea

    move-object/from16 v20, v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v20

    move/from16 v8, v20

    :goto_ad
    move/from16 v20, v8

    move/from16 v21, v7

    sub-int v20, v20, v21

    const/16 v21, 0xf

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_f3

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    move/from16 v23, v7

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x1

    move/from16 v23, v8

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x2

    const/16 v23, 0x2

    aput v23, v21, v22

    move-object/from16 v2, v20

    goto :goto_76

    :cond_ea
    move/from16 v20, v8

    const/16 v21, 0x2

    add-int/lit8 v20, v20, 0x2

    move/from16 v8, v20

    goto :goto_ad

    :cond_f3
    move-object/from16 v20, v5

    const-string v21, "<!doctype"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v8, v20

    move/from16 v20, v8

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_111

    move-object/from16 v20, v5

    const-string v21, "<html"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v8, v20

    :cond_111
    move/from16 v20, v8

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_13d

    move-object/from16 v20, v5

    const-string v21, "<head"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v9, v20

    move-object/from16 v20, v5

    const-string v21, "<body"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v10, v20

    move/from16 v20, v9

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_1ab

    move/from16 v20, v9

    move/from16 v8, v20

    :cond_13d
    :goto_13d
    move/from16 v20, v8

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_1c3

    move/from16 v20, v8

    const/16 v21, 0x32

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_1c3

    move-object/from16 v20, v5

    const-string v21, "</html>"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v9, v20

    move/from16 v20, v9

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ge v0, v1, :cond_1ba

    move-object/from16 v20, v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v20

    move/from16 v9, v20

    :goto_16d
    move/from16 v20, v9

    move/from16 v21, v8

    sub-int v20, v20, v21

    const/16 v21, 0x1e

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_1c3

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    move/from16 v23, v8

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x1

    move/from16 v23, v9

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x2

    const/16 v23, 0x3

    aput v23, v21, v22

    move-object/from16 v2, v20

    goto/16 :goto_76

    :cond_1ab
    move/from16 v20, v10

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_13d

    move/from16 v20, v10

    move/from16 v8, v20

    goto :goto_13d

    :cond_1ba
    move/from16 v20, v9

    const/16 v21, 0x7

    add-int/lit8 v20, v20, 0x7

    move/from16 v9, v20

    goto :goto_16d

    :cond_1c3
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    invoke-direct/range {v20 .. v21}, Lcom/mycomy/chat3/MainActivity;->findPythonStart(Ljava/lang/String;)I

    move-result v20

    move/from16 v9, v20

    move/from16 v20, v9

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_221

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move/from16 v22, v9

    invoke-direct/range {v20 .. v22}, Lcom/mycomy/chat3/MainActivity;->findPythonEnd(Ljava/lang/String;I)I

    move-result v20

    move/from16 v10, v20

    move/from16 v20, v10

    move/from16 v21, v9

    sub-int v20, v20, v21

    const/16 v21, 0x14

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_221

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    move/from16 v23, v9

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x1

    move/from16 v23, v10

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x2

    const/16 v23, 0x4

    aput v23, v21, v22

    move-object/from16 v2, v20

    goto/16 :goto_76

    :cond_221
    move-object/from16 v20, v3

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v10, v20

    move-object/from16 v20, v10

    const-string v21, "{"

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v20

    if-nez v20, :cond_23d

    move-object/from16 v20, v10

    const-string v21, "["

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v20

    if-eqz v20, :cond_356

    :cond_23d
    move-object/from16 v20, v10

    const/16 v21, 0x0

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->charAt(I)C

    move-result v20

    move/from16 v11, v20

    move/from16 v20, v11

    const/16 v21, 0x7b

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_2e5

    const/16 v20, 0x7d

    :goto_253
    move/from16 v12, v20

    const/16 v20, 0x0

    move/from16 v13, v20

    const/16 v20, -0x1

    move/from16 v14, v20

    const/16 v20, 0x0

    move/from16 v15, v20

    const/16 v20, 0x0

    move/from16 v16, v20

    const/16 v20, 0x0

    move/from16 v17, v20

    :goto_269
    move/from16 v20, v17

    move-object/from16 v21, v10

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v21

    move/from16 v0, v20

    move/from16 v1, v21

    if-lt v0, v1, :cond_2e9

    :goto_277
    move/from16 v20, v14

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_356

    move/from16 v20, v14

    const/16 v21, 0xf

    move/from16 v0, v20

    move/from16 v1, v21

    if-le v0, v1, :cond_356

    move-object/from16 v20, v10

    move/from16 v21, v14

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v17, v20

    move-object/from16 v20, v17

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->length()I

    move-result v20

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_356

    move-object/from16 v20, v3

    move-object/from16 v21, v10

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v20

    move/from16 v18, v20

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x0

    move/from16 v23, v18

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x1

    move/from16 v23, v18

    move/from16 v24, v14

    add-int v23, v23, v24

    aput v23, v21, v22

    move-object/from16 v27, v20

    move-object/from16 v20, v27

    move-object/from16 v21, v27

    const/16 v22, 0x2

    const/16 v23, 0x5

    aput v23, v21, v22

    move-object/from16 v2, v20

    goto/16 :goto_76

    :cond_2e5
    const/16 v20, 0x5d

    goto/16 :goto_253

    :cond_2e9
    move-object/from16 v20, v10

    move/from16 v21, v17

    invoke-virtual/range {v20 .. v21}, Ljava/lang/String;->charAt(I)C

    move-result v20

    move/from16 v18, v20

    move/from16 v20, v16

    if-eqz v20, :cond_2ff

    const/16 v20, 0x0

    move/from16 v16, v20

    :cond_2fb
    :goto_2fb
    add-int/lit8 v17, v17, 0x1

    goto/16 :goto_269

    :cond_2ff
    move/from16 v20, v18

    const/16 v21, 0x5c

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_30e

    const/16 v20, 0x1

    move/from16 v16, v20

    goto :goto_2fb

    :cond_30e
    move/from16 v20, v18

    const/16 v21, 0x22

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_324

    move/from16 v20, v15

    if-eqz v20, :cond_321

    const/16 v20, 0x0

    :goto_31e
    move/from16 v15, v20

    goto :goto_2fb

    :cond_321
    const/16 v20, 0x1

    goto :goto_31e

    :cond_324
    move/from16 v20, v15

    if-eqz v20, :cond_329

    goto :goto_2fb

    :cond_329
    move/from16 v20, v18

    move/from16 v21, v11

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_336

    add-int/lit8 v13, v13, 0x1

    goto :goto_2fb

    :cond_336
    move/from16 v20, v18

    move/from16 v21, v12

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_2fb

    add-int/lit8 v13, v13, -0x1

    move/from16 v20, v13

    const/16 v21, 0x0

    move/from16 v0, v20

    move/from16 v1, v21

    if-ne v0, v1, :cond_2fb

    move/from16 v20, v17

    const/16 v21, 0x1

    add-int/lit8 v20, v20, 0x1

    move/from16 v14, v20

    goto/16 :goto_277

    :cond_356
    const/16 v20, 0x0

    check-cast v20, [I

    move-object/from16 v2, v20

    goto/16 :goto_76
.end method

.method private dp(I)I
    .registers 7

    move-object v0, p0

    move v1, p1

    move v3, v1

    int-to-float v3, v3

    move-object v4, v0

    invoke-virtual {v4}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-int v3, v3

    move v0, v3

    return v0
.end method

.method private escapeJson(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    move-object v0, p0

    move-object v1, p1

    move-object v7, v1

    if-nez v7, :cond_9

    const-string v7, "null"

    move-object v0, v7

    :goto_8
    return-object v0

    :cond_9
    new-instance v7, Ljava/lang/StringBuilder;

    move-object v9, v7

    move-object v7, v9

    move-object v8, v9

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v7

    move-object v7, v3

    const/16 v8, 0x22

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v7, 0x0

    move v4, v7

    :goto_1b
    move v7, v4

    move-object v8, v1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v7, v8, :cond_31

    move-object v7, v3

    const/16 v8, 0x22

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object v7, v3

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    goto :goto_8

    :cond_31
    move-object v7, v1

    move v8, v4

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v5, v7

    move v7, v5

    const/16 v8, 0x22

    if-ne v7, v8, :cond_47

    move-object v7, v3

    const-string v8, "\\\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    :goto_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_47
    move v7, v5

    const/16 v8, 0x5c

    if-ne v7, v8, :cond_54

    move-object v7, v3

    const-string v8, "\\\\"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_44

    :cond_54
    move v7, v5

    const/16 v8, 0xa

    if-ne v7, v8, :cond_61

    move-object v7, v3

    const-string v8, "\\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_44

    :cond_61
    move v7, v5

    const/16 v8, 0xd

    if-ne v7, v8, :cond_6e

    move-object v7, v3

    const-string v8, "\\r"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_44

    :cond_6e
    move v7, v5

    const/16 v8, 0x9

    if-ne v7, v8, :cond_7b

    move-object v7, v3

    const-string v8, "\\t"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_44

    :cond_7b
    move-object v7, v3

    move v8, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    goto :goto_44
.end method

.method private fetchLatestOwnerMessage()Ljava/lang/String;
    .registers 39

    move-object/from16 v2, p0

    const/16 v31, 0x0

    check-cast v31, Ljava/net/HttpURLConnection;

    move-object/from16 v4, v31

    const/16 v31, 0x0

    check-cast v31, Ljava/io/InputStream;

    move-object/from16 v5, v31

    const/16 v31, 0x0

    check-cast v31, Ljava/io/BufferedReader;

    move-object/from16 v6, v31

    move-object/from16 v31, v2

    :try_start_16
    invoke-direct/range {v31 .. v31}, Lcom/mycomy/chat3/MainActivity;->r1()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v11, v31

    move-object/from16 v31, v2

    invoke-direct/range {v31 .. v31}, Lcom/mycomy/chat3/MainActivity;->r2()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v12, v31

    new-instance v31, Ljava/net/URL;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    new-instance v33, Ljava/lang/StringBuffer;

    move-object/from16 v37, v33

    move-object/from16 v33, v37

    move-object/from16 v34, v37

    invoke-direct/range {v34 .. v34}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v34, Ljava/lang/StringBuffer;

    move-object/from16 v37, v34

    move-object/from16 v34, v37

    move-object/from16 v35, v37

    invoke-direct/range {v35 .. v35}, Ljava/lang/StringBuffer;-><init>()V

    const-string v35, "https://api.telegram.org/bot"

    invoke-virtual/range {v34 .. v35}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v34

    move-object/from16 v35, v11

    invoke-virtual/range {v34 .. v35}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v34

    invoke-virtual/range {v34 .. v34}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v34

    invoke-virtual/range {v33 .. v34}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v33

    const-string v34, "/getUpdates?offset=-100&limit=100"

    invoke-virtual/range {v33 .. v34}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v33

    invoke-virtual/range {v33 .. v33}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v33

    invoke-direct/range {v32 .. v33}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object/from16 v13, v31

    move-object/from16 v31, v13

    invoke-virtual/range {v31 .. v31}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v31

    check-cast v31, Ljava/net/HttpURLConnection;

    move-object/from16 v4, v31

    move-object/from16 v31, v4

    const-string v32, "GET"

    invoke-virtual/range {v31 .. v32}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    move-object/from16 v31, v4

    const/16 v32, 0x2710

    invoke-virtual/range {v31 .. v32}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    move-object/from16 v31, v4

    const/16 v32, 0x3a98

    invoke-virtual/range {v31 .. v32}, Ljava/net/URLConnection;->setReadTimeout(I)V

    move-object/from16 v31, v4

    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v31

    move/from16 v14, v31

    move/from16 v31, v14

    const/16 v32, 0xc8

    move/from16 v0, v31

    move/from16 v1, v32

    if-lt v0, v1, :cond_a0

    move/from16 v31, v14

    const/16 v32, 0x12c

    move/from16 v0, v31

    move/from16 v1, v32

    if-lt v0, v1, :cond_d2

    :cond_a0
    const/16 v31, 0x0

    check-cast v31, Ljava/lang/String;
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_a4} :catch_291
    .catchall {:try_start_16 .. :try_end_a4} :catchall_2c7

    move-object/from16 v9, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_af

    move-object/from16 v31, v6

    :try_start_ac
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_af} :catch_c6
    .catchall {:try_start_ac .. :try_end_af} :catchall_2c7

    :cond_af
    :goto_af
    move-object/from16 v31, v5

    if-eqz v31, :cond_b8

    move-object/from16 v31, v5

    :try_start_b5
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_b8} :catch_ca
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_2c7

    :cond_b8
    :goto_b8
    move-object/from16 v31, v4

    if-eqz v31, :cond_c1

    move-object/from16 v31, v4

    :try_start_be
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_c1} :catch_ce
    .catchall {:try_start_be .. :try_end_c1} :catchall_2c7

    :cond_c1
    :goto_c1
    move-object/from16 v31, v9

    move-object/from16 v2, v31

    :goto_c5
    return-object v2

    :catch_c6
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_af

    :catch_ca
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_b8

    :catch_ce
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_c1

    :cond_d2
    move-object/from16 v31, v4

    :try_start_d4
    invoke-virtual/range {v31 .. v31}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v31

    move-object/from16 v5, v31

    move-object/from16 v31, v4

    invoke-virtual/range {v31 .. v31}, Ljava/net/URLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v15, v31

    move-object/from16 v31, v15

    if-eqz v31, :cond_109

    move-object/from16 v31, v15

    invoke-virtual/range {v31 .. v31}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v31

    const-string v32, "gzip"

    invoke-virtual/range {v31 .. v32}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v31

    const/16 v32, 0x0

    move/from16 v0, v31

    move/from16 v1, v32

    if-lt v0, v1, :cond_109

    new-instance v31, Ljava/util/zip/GZIPInputStream;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    move-object/from16 v33, v5

    invoke-direct/range {v32 .. v33}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v5, v31

    :cond_109
    new-instance v31, Ljava/io/BufferedReader;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    new-instance v33, Ljava/io/InputStreamReader;

    move-object/from16 v37, v33

    move-object/from16 v33, v37

    move-object/from16 v34, v37

    move-object/from16 v35, v5

    const-string v36, "UTF-8"

    invoke-direct/range {v34 .. v36}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct/range {v32 .. v33}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object/from16 v6, v31

    new-instance v31, Ljava/lang/StringBuilder;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    invoke-direct/range {v32 .. v32}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v31

    :goto_132
    move-object/from16 v31, v6

    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    move-object/from16 v17, v32

    if-nez v31, :cond_190

    move-object/from16 v31, v16

    invoke-virtual/range {v31 .. v31}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v31

    move-object/from16 v18, v31

    new-instance v31, Lorg/json/JSONObject;

    move-object/from16 v37, v31

    move-object/from16 v31, v37

    move-object/from16 v32, v37

    move-object/from16 v33, v18

    invoke-direct/range {v32 .. v33}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object/from16 v19, v31

    move-object/from16 v31, v19

    const-string v32, "ok"

    const/16 v33, 0x0

    invoke-virtual/range {v31 .. v33}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v31

    move/from16 v20, v31

    move/from16 v31, v20

    if-nez v31, :cond_1a5

    const/16 v31, 0x0

    check-cast v31, Ljava/lang/String;
    :try_end_16d
    .catch Ljava/lang/Exception; {:try_start_d4 .. :try_end_16d} :catch_291
    .catchall {:try_start_d4 .. :try_end_16d} :catchall_2c7

    move-object/from16 v9, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_178

    move-object/from16 v31, v6

    :try_start_175
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_178
    .catch Ljava/lang/Exception; {:try_start_175 .. :try_end_178} :catch_199
    .catchall {:try_start_175 .. :try_end_178} :catchall_2c7

    :cond_178
    :goto_178
    move-object/from16 v31, v5

    if-eqz v31, :cond_181

    move-object/from16 v31, v5

    :try_start_17e
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_181
    .catch Ljava/lang/Exception; {:try_start_17e .. :try_end_181} :catch_19d
    .catchall {:try_start_17e .. :try_end_181} :catchall_2c7

    :cond_181
    :goto_181
    move-object/from16 v31, v4

    if-eqz v31, :cond_18a

    move-object/from16 v31, v4

    :try_start_187
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_18a
    .catch Ljava/lang/Exception; {:try_start_187 .. :try_end_18a} :catch_1a1
    .catchall {:try_start_187 .. :try_end_18a} :catchall_2c7

    :cond_18a
    :goto_18a
    move-object/from16 v31, v9

    move-object/from16 v2, v31

    goto/16 :goto_c5

    :cond_190
    move-object/from16 v31, v16

    move-object/from16 v32, v17

    :try_start_194
    invoke-virtual/range {v31 .. v32}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    goto :goto_132

    :catch_199
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_178

    :catch_19d
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_181

    :catch_1a1
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_18a

    :cond_1a5
    move-object/from16 v31, v19

    const-string v32, "result"

    invoke-virtual/range {v31 .. v32}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v31

    move-object/from16 v21, v31

    move-object/from16 v31, v21

    if-nez v31, :cond_1e6

    const/16 v31, 0x0

    check-cast v31, Ljava/lang/String;
    :try_end_1b7
    .catch Ljava/lang/Exception; {:try_start_194 .. :try_end_1b7} :catch_291
    .catchall {:try_start_194 .. :try_end_1b7} :catchall_2c7

    move-object/from16 v9, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_1c2

    move-object/from16 v31, v6

    :try_start_1bf
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_1c2
    .catch Ljava/lang/Exception; {:try_start_1bf .. :try_end_1c2} :catch_1da
    .catchall {:try_start_1bf .. :try_end_1c2} :catchall_2c7

    :cond_1c2
    :goto_1c2
    move-object/from16 v31, v5

    if-eqz v31, :cond_1cb

    move-object/from16 v31, v5

    :try_start_1c8
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_1cb
    .catch Ljava/lang/Exception; {:try_start_1c8 .. :try_end_1cb} :catch_1de
    .catchall {:try_start_1c8 .. :try_end_1cb} :catchall_2c7

    :cond_1cb
    :goto_1cb
    move-object/from16 v31, v4

    if-eqz v31, :cond_1d4

    move-object/from16 v31, v4

    :try_start_1d1
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1d4
    .catch Ljava/lang/Exception; {:try_start_1d1 .. :try_end_1d4} :catch_1e2
    .catchall {:try_start_1d1 .. :try_end_1d4} :catchall_2c7

    :cond_1d4
    :goto_1d4
    move-object/from16 v31, v9

    move-object/from16 v2, v31

    goto/16 :goto_c5

    :catch_1da
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_1c2

    :catch_1de
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_1cb

    :catch_1e2
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_1d4

    :cond_1e6
    const/16 v31, 0x0

    :try_start_1e8
    check-cast v31, Ljava/lang/String;

    move-object/from16 v22, v31

    const/16 v31, 0x0

    move/from16 v23, v31

    :goto_1f0
    move/from16 v31, v23

    move-object/from16 v32, v21

    invoke-virtual/range {v32 .. v32}, Lorg/json/JSONArray;->length()I
    :try_end_1f7
    .catch Ljava/lang/Exception; {:try_start_1e8 .. :try_end_1f7} :catch_291
    .catchall {:try_start_1e8 .. :try_end_1f7} :catchall_2c7

    move-result v32

    move/from16 v0, v31

    move/from16 v1, v32

    if-lt v0, v1, :cond_223

    move-object/from16 v31, v22

    move-object/from16 v9, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_20b

    move-object/from16 v31, v6

    :try_start_208
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_20b
    .catch Ljava/lang/Exception; {:try_start_208 .. :try_end_20b} :catch_285
    .catchall {:try_start_208 .. :try_end_20b} :catchall_2c7

    :cond_20b
    :goto_20b
    move-object/from16 v31, v5

    if-eqz v31, :cond_214

    move-object/from16 v31, v5

    :try_start_211
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_214
    .catch Ljava/lang/Exception; {:try_start_211 .. :try_end_214} :catch_289
    .catchall {:try_start_211 .. :try_end_214} :catchall_2c7

    :cond_214
    :goto_214
    move-object/from16 v31, v4

    if-eqz v31, :cond_21d

    move-object/from16 v31, v4

    :try_start_21a
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_21d
    .catch Ljava/lang/Exception; {:try_start_21a .. :try_end_21d} :catch_28d
    .catchall {:try_start_21a .. :try_end_21d} :catchall_2c7

    :cond_21d
    :goto_21d
    move-object/from16 v31, v9

    move-object/from16 v2, v31

    goto/16 :goto_c5

    :cond_223
    move-object/from16 v31, v21

    move/from16 v32, v23

    :try_start_227
    invoke-virtual/range {v31 .. v32}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v31

    move-object/from16 v24, v31

    move-object/from16 v31, v24

    if-nez v31, :cond_234

    :cond_231
    :goto_231
    add-int/lit8 v23, v23, 0x1

    goto :goto_1f0

    :cond_234
    move-object/from16 v31, v24

    const-string v32, "message"

    invoke-virtual/range {v31 .. v32}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v31

    move-object/from16 v25, v31

    move-object/from16 v31, v25

    if-nez v31, :cond_243

    goto :goto_231

    :cond_243
    move-object/from16 v31, v25

    const-string v32, "from"

    invoke-virtual/range {v31 .. v32}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v31

    move-object/from16 v26, v31

    move-object/from16 v31, v26

    if-nez v31, :cond_252

    goto :goto_231

    :cond_252
    move-object/from16 v31, v26

    const-string v32, "id"

    const-string v33, ""

    invoke-virtual/range {v31 .. v33}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v27, v31

    move-object/from16 v31, v27

    move-object/from16 v32, v12

    invoke-virtual/range {v31 .. v32}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31

    if-eqz v31, :cond_231

    move-object/from16 v31, v25

    const-string v32, "text"

    invoke-virtual/range {v31 .. v32}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v28, v31

    move-object/from16 v31, v28

    if-eqz v31, :cond_231

    move-object/from16 v31, v28

    const-string v32, "null"

    invoke-virtual/range {v31 .. v32}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_27d
    .catch Ljava/lang/Exception; {:try_start_227 .. :try_end_27d} :catch_291
    .catchall {:try_start_227 .. :try_end_27d} :catchall_2c7

    move-result v31

    if-nez v31, :cond_231

    move-object/from16 v31, v28

    move-object/from16 v22, v31

    goto :goto_231

    :catch_285
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_20b

    :catch_289
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_214

    :catch_28d
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_21d

    :catch_291
    move-exception v31

    move-object/from16 v11, v31

    const/16 v31, 0x0

    :try_start_296
    check-cast v31, Ljava/lang/String;
    :try_end_298
    .catchall {:try_start_296 .. :try_end_298} :catchall_2c7

    move-object/from16 v9, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_2a3

    move-object/from16 v31, v6

    :try_start_2a0
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_2a3
    .catch Ljava/lang/Exception; {:try_start_2a0 .. :try_end_2a3} :catch_2bb
    .catchall {:try_start_2a0 .. :try_end_2a3} :catchall_2c7

    :cond_2a3
    :goto_2a3
    move-object/from16 v31, v5

    if-eqz v31, :cond_2ac

    move-object/from16 v31, v5

    :try_start_2a9
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_2ac
    .catch Ljava/lang/Exception; {:try_start_2a9 .. :try_end_2ac} :catch_2bf
    .catchall {:try_start_2a9 .. :try_end_2ac} :catchall_2c7

    :cond_2ac
    :goto_2ac
    move-object/from16 v31, v4

    if-eqz v31, :cond_2b5

    move-object/from16 v31, v4

    :try_start_2b2
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2b5
    .catch Ljava/lang/Exception; {:try_start_2b2 .. :try_end_2b5} :catch_2c3
    .catchall {:try_start_2b2 .. :try_end_2b5} :catchall_2c7

    :cond_2b5
    :goto_2b5
    move-object/from16 v31, v9

    move-object/from16 v2, v31

    goto/16 :goto_c5

    :catch_2bb
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2a3

    :catch_2bf
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2ac

    :catch_2c3
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2b5

    :catchall_2c7
    move-exception v31

    move-object/from16 v7, v31

    move-object/from16 v31, v6

    if-eqz v31, :cond_2d3

    move-object/from16 v31, v6

    :try_start_2d0
    invoke-virtual/range {v31 .. v31}, Ljava/io/BufferedReader;->close()V
    :try_end_2d3
    .catch Ljava/lang/Exception; {:try_start_2d0 .. :try_end_2d3} :catch_2e8

    :cond_2d3
    :goto_2d3
    move-object/from16 v31, v5

    if-eqz v31, :cond_2dc

    move-object/from16 v31, v5

    :try_start_2d9
    invoke-virtual/range {v31 .. v31}, Ljava/io/InputStream;->close()V
    :try_end_2dc
    .catch Ljava/lang/Exception; {:try_start_2d9 .. :try_end_2dc} :catch_2ec

    :cond_2dc
    :goto_2dc
    move-object/from16 v31, v4

    if-eqz v31, :cond_2e5

    move-object/from16 v31, v4

    :try_start_2e2
    invoke-virtual/range {v31 .. v31}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2e5
    .catch Ljava/lang/Exception; {:try_start_2e2 .. :try_end_2e5} :catch_2f0

    :cond_2e5
    :goto_2e5
    move-object/from16 v31, v7

    throw v31

    :catch_2e8
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2d3

    :catch_2ec
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2dc

    :catch_2f0
    move-exception v31

    move-object/from16 v29, v31

    goto :goto_2e5
.end method

.method private findBalancedClose(Ljava/lang/String;ICC)I
    .registers 20

    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    const/4 v12, 0x0

    move v6, v12

    const/4 v12, 0x0

    move v7, v12

    const/4 v12, 0x0

    move v8, v12

    move v12, v2

    move v9, v12

    :goto_11
    move v12, v9

    move-object v13, v1

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-lt v12, v13, :cond_1c

    const/4 v12, -0x1

    move v0, v12

    :goto_1b
    return v0

    :cond_1c
    move-object v12, v1

    move v13, v9

    invoke-virtual {v12, v13}, Ljava/lang/String;->charAt(I)C

    move-result v12

    move v10, v12

    move v12, v8

    if-eqz v12, :cond_30

    move v12, v10

    const/16 v13, 0xa

    if-ne v12, v13, :cond_2d

    const/4 v12, 0x0

    move v8, v12

    :cond_2d
    :goto_2d
    add-int/lit8 v9, v9, 0x1

    goto :goto_11

    :cond_30
    move v12, v10

    const/16 v13, 0x2f

    if-ne v12, v13, :cond_50

    move v12, v9

    const/4 v13, 0x1

    add-int/lit8 v12, v12, 0x1

    move-object v13, v1

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_50

    move-object v12, v1

    move v13, v9

    const/4 v14, 0x1

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v12, v13}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v13, 0x2f

    if-ne v12, v13, :cond_50

    const/4 v12, 0x1

    move v8, v12

    goto :goto_2d

    :cond_50
    move v12, v10

    const/16 v13, 0x22

    if-eq v12, v13, :cond_5a

    move v12, v10

    const/16 v13, 0x27

    if-ne v12, v13, :cond_5f

    :cond_5a
    move v12, v7

    if-eqz v12, :cond_63

    const/4 v12, 0x0

    :goto_5e
    move v7, v12

    :cond_5f
    move v12, v7

    if-eqz v12, :cond_65

    goto :goto_2d

    :cond_63
    const/4 v12, 0x1

    goto :goto_5e

    :cond_65
    move v12, v10

    move v13, v3

    if-ne v12, v13, :cond_6c

    add-int/lit8 v6, v6, 0x1

    goto :goto_2d

    :cond_6c
    move v12, v10

    move v13, v4

    if-ne v12, v13, :cond_2d

    add-int/lit8 v6, v6, -0x1

    move v12, v6

    const/4 v13, 0x0

    if-ne v12, v13, :cond_2d

    move v12, v9

    const/4 v13, 0x1

    add-int/lit8 v12, v12, 0x1

    move v0, v12

    goto :goto_1b
.end method

.method private findPythonEnd(Ljava/lang/String;I)I
    .registers 13

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    const/4 v7, 0x0

    move v4, v7

    move v7, v2

    move v5, v7

    :goto_7
    move v7, v5

    move-object v8, v1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v7, v8, :cond_16

    move-object v7, v1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    move v0, v7

    :goto_15
    return v0

    :cond_16
    move-object v7, v1

    move v8, v5

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_41

    add-int/lit8 v4, v4, 0x1

    move v7, v5

    const/4 v8, 0x1

    add-int/lit8 v7, v7, 0x1

    move-object v8, v1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_41

    move-object v7, v1

    move v8, v5

    const/4 v9, 0x1

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_41

    move v7, v4

    const/4 v8, 0x3

    if-le v7, v8, :cond_41

    move v7, v5

    move v0, v7

    goto :goto_15

    :cond_41
    add-int/lit8 v5, v5, 0x1

    goto :goto_7
.end method

.method private findPythonStart(Ljava/lang/String;)I
    .registers 17

    move-object v0, p0

    move-object/from16 v1, p1

    const/4 v10, 0x6

    new-array v10, v10, [Ljava/lang/String;

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x0

    const-string v13, "def "

    aput-object v13, v11, v12

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x1

    const-string v13, "class "

    aput-object v13, v11, v12

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x2

    const-string v13, "import "

    aput-object v13, v11, v12

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x3

    const-string v13, "from "

    aput-object v13, v11, v12

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x4

    const-string v13, "if __name__"

    aput-object v13, v11, v12

    move-object v14, v10

    move-object v10, v14

    move-object v11, v14

    const/4 v12, 0x5

    const-string v13, "async def "

    aput-object v13, v11, v12

    move-object v3, v10

    const/4 v10, -0x1

    move v4, v10

    const/4 v10, 0x0

    move v5, v10

    :goto_3b
    move v10, v5

    move-object v11, v3

    array-length v11, v11

    if-lt v10, v11, :cond_43

    move v10, v4

    move v0, v10

    return v0

    :cond_43
    move-object v10, v3

    move v11, v5

    aget-object v10, v10, v11

    move-object v6, v10

    const/4 v10, 0x0

    move v7, v10

    :goto_4a
    move-object v10, v1

    move-object v11, v6

    move v12, v7

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v10

    move v8, v10

    move v10, v8

    const/4 v11, 0x0

    if-ge v10, v11, :cond_59

    :goto_56
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b

    :cond_59
    move v10, v8

    const/4 v11, 0x0

    if-eq v10, v11, :cond_6a

    move-object v10, v1

    move v11, v8

    const/4 v12, 0x1

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0xa

    if-ne v10, v11, :cond_75

    :cond_6a
    move v10, v4

    const/4 v11, 0x0

    if-lt v10, v11, :cond_72

    move v10, v8

    move v11, v4

    if-ge v10, v11, :cond_74

    :cond_72
    move v10, v8

    move v4, v10

    :cond_74
    goto :goto_56

    :cond_75
    move v10, v8

    const/4 v11, 0x1

    add-int/lit8 v10, v10, 0x1

    move v7, v10

    goto :goto_4a
.end method

.method private generateRandomPart()Ljava/lang/String;
    .registers 12

    move-object v0, p0

    const-string v6, "abcdefghijklmnopqrstuvwxyz0123456789"

    move-object v2, v6

    new-instance v6, Ljava/lang/StringBuilder;

    move-object v10, v6

    move-object v6, v10

    move-object v7, v10

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v6

    const/4 v6, 0x0

    move v4, v6

    :goto_f
    move v6, v4

    const/16 v7, 0xc

    if-lt v6, v7, :cond_1b

    move-object v6, v3

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    return-object v0

    :cond_1b
    move-object v6, v3

    move-object v7, v2

    move-object v8, v0

    iget-object v8, v8, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    move-object v9, v2

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/util/Random;->nextInt(I)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_f
.end method

.method private getScreenWidth()I
    .registers 4

    move-object v0, p0

    move-object v2, v0

    invoke-virtual {v2}, Landroid/view/ContextThemeWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    move v0, v2

    return v0
.end method

.method private hideKeyboard()V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v4, v0

    :try_start_2
    const-string v5, "input_method"

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodManager;

    move-object v2, v4

    move-object v4, v2

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_17} :catch_19

    move-result v4

    :goto_18
    return-void

    :catch_19
    move-exception v4

    move-object v2, v4

    goto :goto_18
.end method

.method private isOnline()Z
    .registers 8

    move-object v0, p0

    move-object v5, v0

    :try_start_2
    const-string v6, "connectivity"

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/ConnectivityManager;

    move-object v2, v5

    move-object v5, v2

    invoke-virtual {v5}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    if-eqz v5, :cond_1b

    move-object v5, v3

    invoke-virtual {v5}, Landroid/net/NetworkInfo;->isConnected()Z
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_18} :catch_20

    move-result v5

    if-nez v5, :cond_1e

    :cond_1b
    const/4 v5, 0x0

    :goto_1c
    move v0, v5

    :goto_1d
    return v0

    :cond_1e
    const/4 v5, 0x1

    goto :goto_1c

    :catch_20
    move-exception v5

    move-object v2, v5

    const/4 v5, 0x1

    move v0, v5

    goto :goto_1d
.end method

.method private isUrl(Ljava/lang/String;)Z
    .registers 7

    move-object v0, p0

    move-object v1, p1

    move-object v3, v1

    if-eqz v3, :cond_17

    move-object v3, v1

    const-string v4, "http://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1a

    move-object v3, v1

    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1a

    :cond_17
    const/4 v3, 0x0

    :goto_18
    move v0, v3

    return v0

    :cond_1a
    const/4 v3, 0x1

    goto :goto_18
.end method

.method private langIdToName(I)Ljava/lang/String;
    .registers 7

    move-object v0, p0

    move v1, p1

    move v3, v1

    const/4 v4, 0x1

    if-ne v3, v4, :cond_a

    const-string v3, "xml"

    move-object v0, v3

    :goto_9
    return-object v0

    :cond_a
    move v3, v1

    const/4 v4, 0x2

    if-ne v3, v4, :cond_12

    const-string v3, "php"

    move-object v0, v3

    goto :goto_9

    :cond_12
    move v3, v1

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1a

    const-string v3, "html"

    move-object v0, v3

    goto :goto_9

    :cond_1a
    move v3, v1

    const/4 v4, 0x4

    if-ne v3, v4, :cond_22

    const-string v3, "python"

    move-object v0, v3

    goto :goto_9

    :cond_22
    move v3, v1

    const/4 v4, 0x5

    if-ne v3, v4, :cond_2a

    const-string v3, "json"

    move-object v0, v3

    goto :goto_9

    :cond_2a
    const-string v3, "code"

    move-object v0, v3

    goto :goto_9
.end method

.method private normalizeLanguage(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v5, v1

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    const-string v6, "js"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    const-string v5, "javascript"

    move-object v0, v5

    :goto_18
    return-object v0

    :cond_19
    move-object v5, v3

    const-string v6, "ts"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_26

    const-string v5, "typescript"

    move-object v0, v5

    goto :goto_18

    :cond_26
    move-object v5, v3

    const-string v6, "py"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    const-string v5, "python"

    move-object v0, v5

    goto :goto_18

    :cond_33
    move-object v5, v3

    const-string v6, "rb"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_40

    const-string v5, "ruby"

    move-object v0, v5

    goto :goto_18

    :cond_40
    move-object v5, v3

    const-string v6, "c++"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_52

    move-object v5, v3

    const-string v6, "cpp"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_56

    :cond_52
    const-string v5, "cpp"

    move-object v0, v5

    goto :goto_18

    :cond_56
    move-object v5, v3

    const-string v6, "c#"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_68

    move-object v5, v3

    const-string v6, "csharp"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6c

    :cond_68
    const-string v5, "csharp"

    move-object v0, v5

    goto :goto_18

    :cond_6c
    move-object v5, v3

    const-string v6, "yml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    const-string v5, "yaml"

    move-object v0, v5

    goto :goto_18

    :cond_79
    move-object v5, v3

    const-string v6, "md"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_86

    const-string v5, "markdown"

    move-object v0, v5

    goto :goto_18

    :cond_86
    move-object v5, v3

    const-string v6, "sh"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_98

    move-object v5, v3

    const-string v6, "bash"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9d

    :cond_98
    const-string v5, "shell"

    move-object v0, v5

    goto/16 :goto_18

    :cond_9d
    move-object v5, v3

    move-object v0, v5

    goto/16 :goto_18
.end method

.method private parseAllBlocks(Ljava/lang/String;)Ljava/util/List;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/mycomy/chat3/MainActivity$MessagePart;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v14, Ljava/util/ArrayList;

    move-object/from16 v20, v14

    move-object/from16 v14, v20

    move-object/from16 v15, v20

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v14

    move-object v14, v1

    if-eqz v14, :cond_1b

    move-object v14, v1

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-ne v14, v15, :cond_1e

    :cond_1b
    move-object v14, v3

    move-object v0, v14

    :goto_1d
    return-object v0

    :cond_1e
    move-object v14, v1

    move-object v4, v14

    :goto_20
    move-object v14, v4

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-gt v14, v15, :cond_2b

    :goto_28
    move-object v14, v3

    move-object v0, v14

    goto :goto_1d

    :cond_2b
    move-object v14, v4

    const-string v15, "```"

    invoke-virtual {v14, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v14

    move v5, v14

    move v14, v5

    const/4 v15, 0x0

    if-lt v14, v15, :cond_107

    move-object v14, v4

    const-string v15, "```"

    move/from16 v16, v5

    const/16 v17, 0x3

    add-int/lit8 v16, v16, 0x3

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v14

    move v6, v14

    move v14, v6

    move v15, v5

    if-le v14, v15, :cond_107

    move-object v14, v4

    const/4 v15, 0x0

    move/from16 v16, v5

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    move-object v7, v14

    move-object v14, v7

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-le v14, v15, :cond_76

    move-object v14, v3

    new-instance v15, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    const-string v17, "text"

    move-object/from16 v18, v7

    const/16 v19, 0x0

    check-cast v19, Ljava/lang/String;

    invoke-direct/range {v16 .. v19}, Lcom/mycomy/chat3/MainActivity$MessagePart;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v14

    :cond_76
    move-object v14, v4

    move v15, v5

    const/16 v16, 0x3

    add-int/lit8 v15, v15, 0x3

    move/from16 v16, v6

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    move-object v8, v14

    const-string v14, "code"

    move-object v9, v14

    move-object v14, v8

    move-object v10, v14

    move-object v14, v8

    const/16 v15, 0xa

    invoke-virtual {v14, v15}, Ljava/lang/String;->indexOf(I)I

    move-result v14

    move v11, v14

    move v14, v11

    const/4 v15, 0x0

    if-le v14, v15, :cond_d6

    move v14, v11

    const/16 v15, 0x1e

    if-ge v14, v15, :cond_d6

    move-object v14, v8

    const/4 v15, 0x0

    move/from16 v16, v11

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v14

    move-object v12, v14

    move-object v14, v12

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-le v14, v15, :cond_d6

    move-object v14, v12

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/16 v15, 0x14

    if-ge v14, v15, :cond_d6

    move-object v14, v12

    const-string v15, " "

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_d6

    move-object v14, v0

    move-object v15, v12

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->normalizeLanguage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    move-object v14, v8

    move v15, v11

    const/16 v16, 0x1

    add-int/lit8 v15, v15, 0x1

    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    move-object v10, v14

    :cond_d6
    move-object v14, v10

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    move-object v10, v14

    move-object v14, v10

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-le v14, v15, :cond_fa

    move-object v14, v3

    new-instance v15, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    const-string v17, "code"

    move-object/from16 v18, v10

    move-object/from16 v19, v9

    invoke-direct/range {v16 .. v19}, Lcom/mycomy/chat3/MainActivity$MessagePart;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v14

    :cond_fa
    move-object v14, v4

    move v15, v6

    const/16 v16, 0x3

    add-int/lit8 v15, v15, 0x3

    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    move-object v4, v14

    goto/16 :goto_20

    :cond_107
    move-object v14, v0

    move-object v15, v4

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->detectAutoCode(Ljava/lang/String;)[I

    move-result-object v14

    move-object v6, v14

    move-object v14, v6

    if-eqz v14, :cond_17f

    move-object v14, v6

    const/4 v15, 0x0

    aget v14, v14, v15

    move v7, v14

    move-object v14, v6

    const/4 v15, 0x1

    aget v14, v14, v15

    move v8, v14

    move-object v14, v0

    move-object v15, v6

    const/16 v16, 0x2

    aget v15, v15, v16

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->langIdToName(I)Ljava/lang/String;

    move-result-object v14

    move-object v9, v14

    move-object v14, v4

    const/4 v15, 0x0

    move/from16 v16, v7

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    move-object v10, v14

    move-object v14, v10

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-le v14, v15, :cond_153

    move-object v14, v3

    new-instance v15, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    const-string v17, "text"

    move-object/from16 v18, v10

    const/16 v19, 0x0

    check-cast v19, Ljava/lang/String;

    invoke-direct/range {v16 .. v19}, Lcom/mycomy/chat3/MainActivity$MessagePart;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v14

    :cond_153
    move-object v14, v4

    move v15, v7

    move/from16 v16, v8

    invoke-virtual/range {v14 .. v16}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    move-object v11, v14

    move-object v14, v3

    new-instance v15, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    const-string v17, "code"

    move-object/from16 v18, v11

    move-object/from16 v19, v9

    invoke-direct/range {v16 .. v19}, Lcom/mycomy/chat3/MainActivity$MessagePart;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v14

    move-object v14, v4

    move v15, v8

    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    move-object v4, v14

    goto/16 :goto_20

    :cond_17f
    move-object v14, v4

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    move-object v4, v14

    move-object v14, v4

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    const/4 v15, 0x0

    if-le v14, v15, :cond_1a5

    move-object v14, v3

    new-instance v15, Lcom/mycomy/chat3/MainActivity$MessagePart;

    move-object/from16 v20, v15

    move-object/from16 v15, v20

    move-object/from16 v16, v20

    const-string v17, "text"

    move-object/from16 v18, v4

    const/16 v19, 0x0

    check-cast v19, Ljava/lang/String;

    invoke-direct/range {v16 .. v19}, Lcom/mycomy/chat3/MainActivity$MessagePart;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v14

    :cond_1a5
    goto/16 :goto_28
.end method

.method private performUpdateCheck()V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-boolean v2, v2, Lcom/mycomy/chat3/MainActivity;->polling:Z

    if-nez v2, :cond_b

    move-object v2, v0

    iget-boolean v2, v2, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    if-eqz v2, :cond_c

    :cond_b
    :goto_b
    return-void

    :cond_c
    move-object v2, v0

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/mycomy/chat3/MainActivity;->polling:Z

    new-instance v2, Ljava/lang/Thread;

    move-object v7, v2

    move-object v2, v7

    move-object v3, v7

    new-instance v4, Lcom/mycomy/chat3/MainActivity$100000004;

    move-object v7, v4

    move-object v4, v7

    move-object v5, v7

    move-object v6, v0

    invoke-direct {v5, v6}, Lcom/mycomy/chat3/MainActivity$100000004;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_b
.end method

.method private r1()Ljava/lang/String;
    .registers 10

    move-object v0, p0

    new-instance v5, Ljava/lang/StringBuilder;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, v5

    const/4 v5, 0x0

    move v3, v5

    :goto_c
    move v5, v3

    sget-object v6, Lcom/mycomy/chat3/MainActivity;->K1:[I

    array-length v6, v6

    if-lt v5, v6, :cond_19

    move-object v5, v2

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    return-object v0

    :cond_19
    move-object v5, v2

    sget-object v6, Lcom/mycomy/chat3/MainActivity;->K1:[I

    move v7, v3

    aget v6, v6, v7

    const/4 v7, 0x0

    xor-int/lit8 v6, v6, 0x0

    int-to-char v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method private r2()Ljava/lang/String;
    .registers 10

    move-object v0, p0

    new-instance v5, Ljava/lang/StringBuilder;

    move-object v8, v5

    move-object v5, v8

    move-object v6, v8

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, v5

    const/4 v5, 0x0

    move v3, v5

    :goto_c
    move v5, v3

    sget-object v6, Lcom/mycomy/chat3/MainActivity;->K2:[I

    array-length v6, v6

    if-lt v5, v6, :cond_19

    move-object v5, v2

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    return-object v0

    :cond_19
    move-object v5, v2

    sget-object v6, Lcom/mycomy/chat3/MainActivity;->K2:[I

    move v7, v3

    aget v6, v6, v7

    const/4 v7, 0x0

    xor-int/lit8 v6, v6, 0x0

    int-to-char v6, v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_c
.end method

.method private scrollToBottom()V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity;->scrollChat:Landroid/widget/ScrollView;

    new-instance v3, Lcom/mycomy/chat3/MainActivity$100000019;

    move-object v6, v3

    move-object v3, v6

    move-object v4, v6

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity$100000019;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    move-result v2

    return-void
.end method

.method private sendMessage()V
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object v10, v1

    iget-boolean v10, v10, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    if-eqz v10, :cond_8

    :goto_7
    return-void

    :cond_8
    move-object v10, v1

    iget-boolean v10, v10, Lcom/mycomy/chat3/MainActivity;->isLoading:Z

    if-eqz v10, :cond_14

    move-object v10, v1

    const-string v11, "\u23f3 \u064a\u0648\u062c\u062f \u0637\u0644\u0628 \u0642\u064a\u062f \u0627\u0644\u0645\u0639\u0627\u0644\u062c\u0629\u060c \u0627\u0646\u062a\u0638\u0631 \u0642\u0644\u064a\u0644\u0627\u064b"

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    goto :goto_7

    :cond_14
    move-object v10, v1

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity;->etInput:Landroid/widget/EditText;

    invoke-virtual {v10}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v10

    invoke-interface {v10}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    move-object v3, v10

    move-object v10, v3

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v11, 0x0

    if-ne v10, v11, :cond_2d

    goto :goto_7

    :cond_2d
    move-object v10, v1

    invoke-direct {v10}, Lcom/mycomy/chat3/MainActivity;->isOnline()Z

    move-result v10

    if-nez v10, :cond_3b

    move-object v10, v1

    const-string v11, "\u26a0\ufe0f \u0644\u0627 \u064a\u0648\u062c\u062f \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a"

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    goto :goto_7

    :cond_3b
    move-object v10, v3

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    const/16 v11, 0x9c4

    if-le v10, v11, :cond_4b

    move-object v10, v1

    const-string v11, "\u26a0\ufe0f \u0627\u0644\u0631\u0633\u0627\u0644\u0629 \u0637\u0648\u064a\u0644\u0629 \u062c\u062f\u0627\u064b\u060c \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649 2500 \u062d\u0631\u0641"

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    goto :goto_7

    :cond_4b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    move-wide v4, v10

    move-wide v10, v4

    move-object v12, v1

    iget-wide v12, v12, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    cmp-long v10, v10, v12

    if-gez v10, :cond_9f

    move-object v10, v1

    iget-wide v10, v10, Lcom/mycomy/chat3/MainActivity;->nextAiAt:J

    move-wide v12, v4

    sub-long/2addr v10, v12

    const/16 v12, 0x1

    int-to-long v12, v12

    div-long/2addr v10, v12

    long-to-int v10, v10

    const/4 v11, 0x1

    add-int/lit8 v10, v10, 0x1

    move v6, v10

    move-object v10, v1

    new-instance v11, Ljava/lang/StringBuffer;

    move-object/from16 v17, v11

    move-object/from16 v11, v17

    move-object/from16 v12, v17

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object/from16 v17, v12

    move-object/from16 v12, v17

    move-object/from16 v13, v17

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    const-string v13, "\u23f3 \u0627\u0644\u0636\u063a\u0637 \u0639\u0627\u0644\u064a\u060c \u0627\u0646\u062a\u0638\u0631 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    move v13, v6

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    const-string v12, " \u062b\u0627\u0646\u064a\u0629"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_9f
    move-object v10, v1

    move-object v11, v3

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addUserMessage(Ljava/lang/String;)V

    move-object v10, v1

    iget-object v10, v10, Lcom/mycomy/chat3/MainActivity;->etInput:Landroid/widget/EditText;

    const-string v11, ""

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object v10, v1

    invoke-direct {v10}, Lcom/mycomy/chat3/MainActivity;->hideKeyboard()V

    move-object v10, v1

    invoke-direct {v10}, Lcom/mycomy/chat3/MainActivity;->createLoadingIndicator()Landroid/view/View;

    move-result-object v10

    move-object v6, v10

    new-instance v10, Landroid/widget/LinearLayout;

    move-object/from16 v17, v10

    move-object/from16 v10, v17

    move-object/from16 v11, v17

    move-object v12, v1

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v7, v10

    move-object v10, v7

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v10, v7

    const v11, 0x800003

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v10, v7

    const/4 v11, 0x0

    move-object v12, v1

    const/4 v13, 0x5

    invoke-direct {v12, v13}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x0

    move-object v14, v1

    const/4 v15, 0x5

    invoke-direct {v14, v15}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v10, v11, v12, v13, v14}, Landroid/view/View;->setPadding(IIII)V

    move-object v10, v7

    move-object v11, v6

    invoke-virtual {v10, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    move-object v10, v1

    move-object v11, v7

    invoke-direct {v10, v11}, Lcom/mycomy/chat3/MainActivity;->addWithAnimation(Landroid/view/View;)V

    move-object v10, v1

    const/4 v11, 0x1

    iput-boolean v11, v10, Lcom/mycomy/chat3/MainActivity;->isLoading:Z

    move-object v10, v3

    move-object v8, v10

    new-instance v10, Ljava/lang/Thread;

    move-object/from16 v17, v10

    move-object/from16 v10, v17

    move-object/from16 v11, v17

    new-instance v12, Lcom/mycomy/chat3/MainActivity$100000011;

    move-object/from16 v17, v12

    move-object/from16 v12, v17

    move-object/from16 v13, v17

    move-object v14, v1

    move-object v15, v8

    move-object/from16 v16, v7

    invoke-direct/range {v13 .. v16}, Lcom/mycomy/chat3/MainActivity$100000011;-><init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-direct {v11, v12}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    goto/16 :goto_7
.end method

.method private showMandatoryUpdateDialog(Ljava/lang/String;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-boolean v0, v0, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    move/from16 v18, v0

    if-eqz v18, :cond_f

    :goto_e
    return-void

    :cond_f
    move-object/from16 v18, v2

    const/16 v19, 0x1

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput-boolean v0, v1, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->updateRunnable:Ljava/lang/Runnable;

    move-object/from16 v18, v0

    if-eqz v18, :cond_36

    move-object/from16 v18, v2

    move-object/from16 v0, v18

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    move-object/from16 v18, v0

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->updateRunnable:Ljava/lang/Runnable;

    move-object/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_36
    new-instance v18, Landroid/widget/FrameLayout;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v5, v18

    move-object/from16 v18, v5

    const/high16 v19, -0x1000000

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setBackgroundColor(I)V

    move-object/from16 v18, v5

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setClickable(Z)V

    move-object/from16 v18, v5

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setFocusable(Z)V

    move-object/from16 v18, v5

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    new-instance v18, Landroid/widget/LinearLayout;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v6, v18

    move-object/from16 v18, v6

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v18, v6

    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object/from16 v18, v6

    move-object/from16 v19, v2

    const/16 v20, 0x1c

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    const/16 v21, 0x20

    invoke-direct/range {v20 .. v21}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x1c

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x20

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/view/View;->setPadding(IIII)V

    new-instance v18, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    invoke-direct/range {v19 .. v19}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v7, v18

    move-object/from16 v18, v7

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v18, v7

    move-object/from16 v19, v2

    const/16 v20, 0x14

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v18, v7

    const-string v19, "#141414"

    invoke-static/range {v19 .. v19}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v19

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v18, v7

    move-object/from16 v19, v2

    const/16 v20, 0x2

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    sget v20, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual/range {v18 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object/from16 v18, v6

    move-object/from16 v19, v7

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v8, v18

    move-object/from16 v18, v8

    const-string v19, "\u26a0\ufe0f"

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v18, v8

    const/16 v19, 0x38

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v18, v8

    const/16 v19, 0x11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v18, v8

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v2

    const/16 v23, 0xa

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v9, v18

    move-object/from16 v18, v9

    const-string v19, "\u0639\u0630\u0631\u0627\u064b \u0639\u0632\u064a\u0632\u064a\u060c\n\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642.\n\u0627\u0636\u063a\u0637 \u0639\u0644\u0649 \u0632\u0631 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0644\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0625\u0644\u0649 \u0646\u0633\u062e\u0629 \u0623\u062d\u062f\u062b."

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v18, v9

    sget v19, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT:I

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v18, v9

    const/16 v19, 0x10

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v18, v9

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    move-object/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v18, v9

    const/16 v19, 0x11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v18, v9

    move-object/from16 v19, v2

    const/16 v20, 0x6

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    const/high16 v20, 0x3f800000    # 1.0f

    invoke-virtual/range {v18 .. v20}, Landroid/widget/TextView;->setLineSpacing(FF)V

    move-object/from16 v18, v9

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v2

    const/16 v23, 0x1c

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/TextView;->setPadding(IIII)V

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    invoke-virtual/range {v18 .. v19}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v10, v18

    move-object/from16 v18, v10

    const-string v19, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v18, v10

    const/high16 v19, -0x1000000

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v18, v10

    const/16 v19, 0x11

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v18, v10

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    move-object/from16 v19, v0

    const/16 v20, 0x1

    invoke-virtual/range {v18 .. v20}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    move-object/from16 v18, v10

    const/16 v19, 0x11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v18, v10

    move-object/from16 v19, v2

    const/16 v20, 0x14

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    const/16 v21, 0x10

    invoke-direct/range {v20 .. v21}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x14

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0x10

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v18, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    invoke-direct/range {v19 .. v19}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v11, v18

    move-object/from16 v18, v11

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v18, v11

    move-object/from16 v19, v2

    const/16 v20, 0xe

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v18, v11

    sget v19, Lcom/mycomy/chat3/MainActivity;->COLOR_ACCENT:I

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    sget v18, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v19, 0x15

    move/from16 v0, v18

    move/from16 v1, v19

    if-lt v0, v1, :cond_3c1

    new-instance v18, Landroid/graphics/drawable/RippleDrawable;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    const-string v20, "#66FFFFFF"

    invoke-static/range {v20 .. v20}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v20

    invoke-static/range {v20 .. v20}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v20

    move-object/from16 v21, v11

    move-object/from16 v22, v11

    invoke-direct/range {v19 .. v22}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v12, v18

    move-object/from16 v18, v10

    move-object/from16 v19, v12

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_255
    move-object/from16 v18, v10

    new-instance v19, Lcom/mycomy/chat3/MainActivity$100000006;

    move-object/from16 v24, v19

    move-object/from16 v19, v24

    move-object/from16 v20, v24

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    invoke-direct/range {v20 .. v22}, Lcom/mycomy/chat3/MainActivity$100000006;-><init>(Lcom/mycomy/chat3/MainActivity;Ljava/lang/String;)V

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v18, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    const/16 v20, -0x1

    const/16 v21, -0x2

    invoke-direct/range {v19 .. v21}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v12, v18

    move-object/from16 v18, v12

    move-object/from16 v19, v2

    const/16 v20, 0xa

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    move-object/from16 v18, v6

    move-object/from16 v19, v10

    move-object/from16 v20, v12

    invoke-virtual/range {v18 .. v20}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v18, Landroid/widget/TextView;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v19 .. v20}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v13, v18

    move-object/from16 v18, v13

    const-string v19, "\u0627\u0644\u062e\u0631\u0648\u062c \u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v18, v13

    sget v19, Lcom/mycomy/chat3/MainActivity;->COLOR_TEXT_DIM:I

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextColor(I)V

    move-object/from16 v18, v13

    const/16 v19, 0x10

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v18, v13

    move-object/from16 v19, v2

    move-object/from16 v0, v19

    iget-object v0, v0, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    move-object/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move-object/from16 v18, v13

    const/16 v19, 0x11

    invoke-virtual/range {v18 .. v19}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v18, v13

    move-object/from16 v19, v2

    const/16 v20, 0x14

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move-object/from16 v20, v2

    const/16 v21, 0xe

    invoke-direct/range {v20 .. v21}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v20

    move-object/from16 v21, v2

    const/16 v22, 0x14

    invoke-direct/range {v21 .. v22}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v21

    move-object/from16 v22, v2

    const/16 v23, 0xe

    invoke-direct/range {v22 .. v23}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v22

    invoke-virtual/range {v18 .. v22}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v18, Landroid/graphics/drawable/GradientDrawable;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    invoke-direct/range {v19 .. v19}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move-object/from16 v14, v18

    move-object/from16 v18, v14

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    move-object/from16 v18, v14

    move-object/from16 v19, v2

    const/16 v20, 0xe

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    move/from16 v0, v19

    int-to-float v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    move-object/from16 v18, v14

    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move-object/from16 v18, v14

    move-object/from16 v19, v2

    const/16 v20, 0x1

    invoke-direct/range {v19 .. v20}, Lcom/mycomy/chat3/MainActivity;->dp(I)I

    move-result v19

    sget v20, Lcom/mycomy/chat3/MainActivity;->COLOR_BORDER:I

    invoke-virtual/range {v18 .. v20}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    move-object/from16 v18, v13

    new-instance v19, Lcom/mycomy/chat3/MainActivity$100000007;

    move-object/from16 v24, v19

    move-object/from16 v19, v24

    move-object/from16 v20, v24

    move-object/from16 v21, v2

    invoke-direct/range {v20 .. v21}, Lcom/mycomy/chat3/MainActivity$100000007;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v18, v6

    move-object/from16 v19, v13

    new-instance v20, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v24, v20

    move-object/from16 v20, v24

    move-object/from16 v21, v24

    const/16 v22, -0x1

    const/16 v23, -0x2

    invoke-direct/range {v21 .. v23}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual/range {v18 .. v20}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v18, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v24, v18

    move-object/from16 v18, v24

    move-object/from16 v19, v24

    move-object/from16 v20, v2

    invoke-direct/range {v20 .. v20}, Lcom/mycomy/chat3/MainActivity;->getScreenWidth()I

    move-result v20

    move/from16 v0, v20

    int-to-float v0, v0

    move/from16 v20, v0

    const v21, 0x3f59999a    # 0.85f

    mul-float v20, v20, v21

    move/from16 v0, v20

    float-to-int v0, v0

    move/from16 v20, v0

    const/16 v21, -0x2

    invoke-direct/range {v19 .. v21}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v15, v18

    move-object/from16 v18, v15

    const/16 v19, 0x11

    move/from16 v0, v19

    move-object/from16 v1, v18

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v15

    invoke-virtual/range {v18 .. v20}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v18, v2

    invoke-virtual/range {v18 .. v18}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v18

    check-cast v18, Landroid/view/ViewGroup;

    move-object/from16 v16, v18

    move-object/from16 v18, v16

    move-object/from16 v19, v5

    new-instance v20, Landroid/widget/FrameLayout$LayoutParams;

    move-object/from16 v24, v20

    move-object/from16 v20, v24

    move-object/from16 v21, v24

    const/16 v22, -0x1

    const/16 v23, -0x1

    invoke-direct/range {v21 .. v23}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual/range {v18 .. v20}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_e

    :cond_3c1
    move-object/from16 v18, v10

    move-object/from16 v19, v11

    invoke-virtual/range {v18 .. v19}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_255
.end method

.method private startNormalApp()V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-boolean v2, v2, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    if-eqz v2, :cond_7

    :goto_6
    return-void

    :cond_7
    move-object v2, v0

    invoke-direct {v2}, Lcom/mycomy/chat3/MainActivity;->buildUI()V

    move-object v2, v0

    const-string v3, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0644\u0639\u064a\u0648\u0646 \u0627\u062e\u0648\u064a \u0645\u0640\u062d\u0645\u0640\u062f \ud83e\udd0d"

    invoke-direct {v2, v3}, Lcom/mycomy/chat3/MainActivity;->addAIMessage(Ljava/lang/String;)V

    move-object v2, v0

    invoke-direct {v2}, Lcom/mycomy/chat3/MainActivity;->startUpdateChecker()V

    goto :goto_6
.end method

.method private startUpdateChecker()V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity;->updateRunnable:Ljava/lang/Runnable;

    if-eqz v2, :cond_7

    :goto_6
    return-void

    :cond_7
    move-object v2, v0

    new-instance v3, Lcom/mycomy/chat3/MainActivity$100000002;

    move-object v7, v3

    move-object v3, v7

    move-object v4, v7

    move-object v5, v0

    invoke-direct {v4, v5}, Lcom/mycomy/chat3/MainActivity$100000002;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    iput-object v3, v2, Lcom/mycomy/chat3/MainActivity;->updateRunnable:Ljava/lang/Runnable;

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity;->updateRunnable:Ljava/lang/Runnable;

    const/16 v4, 0x1388

    move-object v5, v0

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity;->rnd:Ljava/util/Random;

    const/16 v6, 0x1388

    invoke-virtual {v5, v6}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    add-int/2addr v4, v5

    int-to-long v4, v4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    goto :goto_6
.end method


# virtual methods
.method public onBackPressed()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object v0, p0

    move-object v2, v0

    iget-boolean v2, v2, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    if-eqz v2, :cond_7

    :goto_6
    return-void

    :cond_7
    move-object v2, v0

    invoke-super {v2}, Landroid/app/Activity;->onBackPressed()V

    goto :goto_6
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v5, v0

    const-string v6, "com.aide.clone"

    invoke-static {v5, v6}, Ladrt/ADRTLogCatReader;->onContext(Landroid/content/Context;Ljava/lang/String;)V

    move-object v5, v0

    move-object v6, v1

    invoke-super {v5, v6}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    move-object v5, v0

    invoke-virtual {v5}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v5

    const/16 v6, 0x400

    const/16 v7, 0x400

    invoke-virtual {v5, v6, v7}, Landroid/view/Window;->setFlags(II)V

    move-object v5, v0

    move-object v6, v0

    :try_start_1b
    invoke-virtual {v6}, Landroid/view/ContextThemeWrapper;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Landroid/graphics/fonts/Font$Builder;

    const-string v8, "fonts/circular.ttf"

    invoke-direct {v7, v6, v8}, Landroid/graphics/fonts/Font$Builder;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object v7

    new-instance v8, Landroid/graphics/fonts/Font$Builder;

    const-string v9, "fonts/bevan.ttf"

    invoke-direct {v8, v6, v9}, Landroid/graphics/fonts/Font$Builder;-><init>(Landroid/content/res/AssetManager;Ljava/lang/String;)V

    invoke-virtual {v8}, Landroid/graphics/fonts/Font$Builder;->build()Landroid/graphics/fonts/Font;

    move-result-object v8

    new-instance v6, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v6, v7}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v6}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v6

    new-instance v7, Landroid/graphics/fonts/FontFamily$Builder;

    invoke-direct {v7, v8}, Landroid/graphics/fonts/FontFamily$Builder;-><init>(Landroid/graphics/fonts/Font;)V

    invoke-virtual {v7}, Landroid/graphics/fonts/FontFamily$Builder;->build()Landroid/graphics/fonts/FontFamily;

    move-result-object v7

    new-instance v8, Landroid/graphics/Typeface$CustomFallbackBuilder;

    invoke-direct {v8, v6}, Landroid/graphics/Typeface$CustomFallbackBuilder;-><init>(Landroid/graphics/fonts/FontFamily;)V

    invoke-virtual {v8, v7}, Landroid/graphics/Typeface$CustomFallbackBuilder;->addCustomFallback(Landroid/graphics/fonts/FontFamily;)Landroid/graphics/Typeface$CustomFallbackBuilder;

    move-result-object v8

    invoke-virtual {v8}, Landroid/graphics/Typeface$CustomFallbackBuilder;->build()Landroid/graphics/Typeface;

    move-result-object v6

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_56} :catch_6b

    :goto_56
    new-instance v5, Ljava/lang/Thread;

    move-object v10, v5

    move-object v5, v10

    move-object v6, v10

    new-instance v7, Lcom/mycomy/chat3/MainActivity$100000001;

    move-object v10, v7

    move-object v7, v10

    move-object v8, v10

    move-object v9, v0

    invoke-direct {v8, v9}, Lcom/mycomy/chat3/MainActivity$100000001;-><init>(Lcom/mycomy/chat3/MainActivity;)V

    invoke-direct {v6, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    # Always start UI immediately so app doesn't stay blank / crash on open
    move-object v5, v0
    invoke-direct {v5}, Lcom/mycomy/chat3/MainActivity;->startNormalApp()V

    return-void

    :catch_6b
    move-exception v5

    move-object v3, v5

    move-object v5, v0

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v6, v5, Lcom/mycomy/chat3/MainActivity;->font:Landroid/graphics/Typeface;

    goto :goto_56
.end method

.method protected onDestroy()V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object v0, p0

    move-object v2, v0

    invoke-super {v2}, Landroid/app/Activity;->onDestroy()V

    move-object v2, v0

    iget-object v2, v2, Lcom/mycomy/chat3/MainActivity;->handler:Landroid/os/Handler;

    const/4 v3, 0x0

    check-cast v3, Ljava/lang/Object;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 10
    .annotation runtime Ljava/lang/Override;
    .end annotation

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, v0

    iget-boolean v4, v4, Lcom/mycomy/chat3/MainActivity;->updateActive:Z

    if-eqz v4, :cond_18

    move v4, v1

    const/4 v5, 0x4

    if-eq v4, v5, :cond_15

    move v4, v1

    const/4 v5, 0x3

    if-eq v4, v5, :cond_15

    move v4, v1

    const/16 v5, 0xbb

    if-ne v4, v5, :cond_18

    :cond_15
    const/4 v4, 0x1

    move v0, v4

    :goto_17
    return v0

    :cond_18
    move-object v4, v0

    move v5, v1

    move-object v6, v2

    invoke-super {v4, v5, v6}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v4

    move v0, v4

    goto :goto_17
.end method
