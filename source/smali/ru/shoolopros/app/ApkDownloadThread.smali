.class public Lru/shoolopros/app/ApkDownloadThread;
.super Ljava/lang/Thread;
.source "ApkDownloadThread.java"


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    iput-object p2, p0, Lru/shoolopros/app/ApkDownloadThread;->url:Ljava/lang/String;

    return-void
.end method


.method private static trySilentInstall(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    if-nez p0, :cond_0

    return v0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pm install -r "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "su"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "-c"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v1, v2, v3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    const-wide/16 v2, 0x8

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    return v0

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Process;->exitValue()I

    move-result v1

    if-nez v1, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method private static percent(II)I
    .locals 4

    if-lez p1, :cond_0

    int-to-long v0, p0

    const-wide/16 v2, 0x64

    mul-long/2addr v0, v2

    int-to-long v2, p1

    div-long/2addr v0, v2

    long-to-int v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static formatProgress(II)Ljava/lang/String;
    .locals 10

    :try_start_0
    const/4 v0, 0x0

    if-lez p1, :cond_unknown

    int-to-long v1, p0

    const-wide/16 v3, 0x64

    mul-long/2addr v1, v3

    int-to-long v3, p1

    div-long/2addr v1, v3

    long-to-int v1, v1

    const/16 v2, 0x64

    if-le v1, v2, :cond_pct_ok

    move v1, v2

    :cond_pct_ok
    const-string v2, "Загрузка обновления обязательна\n\nСкачано: %.1f МБ из %.1f МБ (%d%%)"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    int-to-float v6, p0

    const v7, 0x49800000

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    int-to-float v6, p1

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v3, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_unknown
    const-string v2, "Загрузка обновления обязательна\n\nСкачано: %.1f МБ"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    int-to-float v6, p0

    const v7, 0x49800000

    div-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v3, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v0, "Идёт обязательная загрузка обновления..."

    return-object v0
.end method

.method private static reportProgress(Lru/shoolopros/app/MainActivity;II)V
    .locals 3

    :try_start_0
    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1, p2}, Lru/shoolopros/app/ApkDownloadThread;->formatProgress(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lru/shoolopros/app/UpdateProgressRunnable;

    invoke-direct {v1, p0, v0}, Lru/shoolopros/app/UpdateProgressRunnable;-><init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void

    :catch_0
    return-void
.end method

# virtual methods
.method public run()V
    .locals 12

    :try_start_0
    iget-object v0, p0, Lru/shoolopros/app/ApkDownloadThread;->url:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x7530

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v1, "User-Agent"

    const-string v2, "SchoolSurveyApp/3.1.8"

    invoke-virtual {v0, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v8

    iget-object v2, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    const-string v4, "update.apk"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v7, 0x0

    const/4 v9, 0x0

    iget-object v2, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    invoke-static {v2, v7, v8}, Lru/shoolopros/app/ApkDownloadThread;->reportProgress(Lru/shoolopros/app/MainActivity;II)V

    const/16 v5, 0x2000

    new-array v5, v5, [B

    :goto_0
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_1

    const/4 v10, 0x0

    invoke-virtual {v4, v5, v10, v6}, Ljava/io/FileOutputStream;->write([BII)V

    add-int/2addr v7, v6

    invoke-static {v7, v8}, Lru/shoolopros/app/ApkDownloadThread;->percent(II)I

    move-result v10

    if-le v10, v9, :cond_next

    move v9, v10

    iget-object v2, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    invoke-static {v2, v7, v8}, Lru/shoolopros/app/ApkDownloadThread;->reportProgress(Lru/shoolopros/app/MainActivity;II)V

    :cond_next
    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v2, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    invoke-static {v2, v7, v8}, Lru/shoolopros/app/ApkDownloadThread;->reportProgress(Lru/shoolopros/app/MainActivity;II)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    if-eqz v7, :cond_2

    invoke-static {v6}, Lru/shoolopros/app/ApkDownloadThread;->trySilentInstall(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    return-void

    :cond_4
    new-instance v8, Lru/shoolopros/app/ApkReadyRunnable;

    invoke-direct {v8, v7, v6}, Lru/shoolopros/app/ApkReadyRunnable;-><init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    return-void
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lru/shoolopros/app/ApkDownloadThread;->a:Lru/shoolopros/app/MainActivity;

    if-nez v1, :cond_3

    return-void

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Не удалось скачать: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lru/shoolopros/app/ApkErrorRunnable;

    invoke-direct {v3, v1, v2}, Lru/shoolopros/app/ApkErrorRunnable;-><init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
