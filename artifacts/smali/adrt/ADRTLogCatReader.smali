.class public Ladrt/ADRTLogCatReader;
.super Ljava/lang/Object;
.source "ADRTLogCatReader.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static context:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 3

    move-object v0, p0

    move-object v1, v0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onContext(Landroid/content/Context;Ljava/lang/String;)V
    .registers 12

    move-object v0, p0

    move-object v1, p1

    sget-object v5, Ladrt/ADRTLogCatReader;->context:Landroid/content/Context;

    if-eqz v5, :cond_7

    :goto_6
    return-void

    :cond_7
    move-object v5, v0

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    sput-object v5, Ladrt/ADRTLogCatReader;->context:Landroid/content/Context;

    const/4 v5, 0x0

    move-object v6, v0

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v7, 0x2

    and-int/lit8 v6, v6, 0x2

    if-eq v5, v6, :cond_21

    const/4 v5, 0x1

    :goto_1c
    move v2, v5

    move v5, v2

    if-nez v5, :cond_23

    goto :goto_6

    :cond_21
    const/4 v5, 0x0

    goto :goto_1c

    :cond_23
    move-object v5, v0

    :try_start_24
    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    move-object v3, v5

    move-object v5, v3

    move-object v6, v1

    const/16 v7, 0x80

    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_30
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_24 .. :try_end_30} :catch_50

    move-result-object v5

    move-object v4, v5

    sget-object v5, Ladrt/ADRTLogCatReader;->context:Landroid/content/Context;

    move-object v6, v1

    invoke-static {v5, v6}, Ladrt/ADRTSender;->onContext(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/Thread;

    move-object v9, v5

    move-object v5, v9

    move-object v6, v9

    new-instance v7, Ladrt/ADRTLogCatReader;

    move-object v9, v7

    move-object v7, v9

    move-object v8, v9

    invoke-direct {v8}, Ladrt/ADRTLogCatReader;-><init>()V

    const-string v8, "LogCat"

    invoke-direct {v6, v7, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    move-object v3, v5

    move-object v5, v3

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    goto :goto_6

    :catch_50
    move-exception v5

    move-object v3, v5

    goto :goto_6
.end method


# virtual methods
.method public run()V
    .registers 11

    move-object v0, p0

    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    const-string v5, "logcat -v threadtime"

    invoke-virtual {v4, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v4

    move-object v1, v4

    new-instance v4, Ljava/io/BufferedReader;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    new-instance v6, Ljava/io/InputStreamReader;

    move-object v9, v6

    move-object v6, v9

    move-object v7, v9

    move-object v8, v1

    invoke-virtual {v8}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v7, 0x14

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v4

    const-string v4, ""

    move-object v3, v4

    :goto_27
    move-object v4, v2

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    move-object v3, v5

    if-eqz v4, :cond_40

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    move-object v9, v4

    move-object v4, v9

    move-object v5, v9

    const/4 v6, 0x0

    move-object v7, v3

    aput-object v7, v5, v6

    invoke-static {v4}, Ladrt/ADRTSender;->sendLogcatLines([Ljava/lang/String;)V
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_3f} :catch_41

    goto :goto_27

    :cond_40
    :goto_40
    return-void

    :catch_41
    move-exception v4

    move-object v1, v4

    goto :goto_40
.end method
