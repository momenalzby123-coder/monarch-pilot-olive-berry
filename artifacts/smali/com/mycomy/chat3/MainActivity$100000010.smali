.class Lcom/mycomy/chat3/MainActivity$100000010;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljavax/net/ssl/HostnameVerifier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mycomy/chat3/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000010"
.end annotation


# instance fields
.field private final this$0:Lcom/mycomy/chat3/MainActivity;


# direct methods
.method constructor <init>(Lcom/mycomy/chat3/MainActivity;)V
    .registers 7

    move-object v0, p0

    move-object v1, p1

    move-object v3, v0

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    move-object v3, v0

    move-object v4, v1

    iput-object v4, v3, Lcom/mycomy/chat3/MainActivity$100000010;->this$0:Lcom/mycomy/chat3/MainActivity;

    return-void
.end method

.method static access$0(Lcom/mycomy/chat3/MainActivity$100000010;)Lcom/mycomy/chat3/MainActivity;
    .registers 5

    move-object v0, p0

    move-object v3, v0

    iget-object v3, v3, Lcom/mycomy/chat3/MainActivity$100000010;->this$0:Lcom/mycomy/chat3/MainActivity;

    move-object v0, v3

    return-object v0
.end method


# virtual methods
.method public verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z
    .registers 8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    const/4 v4, 0x1

    move v0, v4

    return v0
.end method
