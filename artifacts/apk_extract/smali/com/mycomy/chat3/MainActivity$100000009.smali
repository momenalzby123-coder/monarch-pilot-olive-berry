.class Lcom/mycomy/chat3/MainActivity$100000009;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000009"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;

.field private final val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;Landroid/view/View;)V
    .registers 9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v0

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object v4, v0

    move-object v5, v1

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000009;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v4, v0

    move-object v5, v2

    iput-object v5, v4, Lcom/mycomy/chat3/MainActivity$100000009;->val$v:Landroid/view/View;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000009;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000009;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v1, p0

    new-instance v5, Landroid/view/animation/ScaleAnimation;

    move-object v15, v5

    move-object v5, v15

    move-object v6, v15

    const v7, 0x3f59999a    # 0.85f

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f59999a    # 0.85f

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/high16 v12, 0x3f000000    # 0.5f

    const/4 v13, 0x1

    const/high16 v14, 0x3f000000    # 0.5f

    invoke-direct/range {v6 .. v14}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFIFIF)V

    move-object v3, v5

    move-object v5, v3

    const/16 v6, 0x96

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Landroid/view/animation/Animation;->setDuration(J)V

    move-object v5, v1

    iget-object v5, v5, Lcom/mycomy/chat3/MainActivity$100000009;->val$v:Landroid/view/View;

    move-object v6, v3

    invoke-virtual {v5, v6}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
