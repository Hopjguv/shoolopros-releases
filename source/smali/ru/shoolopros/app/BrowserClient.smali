.class Lru/shoolopros/app/BrowserClient;
.super Landroid/webkit/WebViewClient;
.source "BrowserClient.java"


# instance fields
.field private final activity:Lru/shoolopros/app/MainActivity;


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    .line 16
    iput-object p1, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    return-void
.end method

.method private handleUrl(Landroid/net/Uri;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 29
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    .line 30
    :goto_0
    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    :cond_3
    const-string v3, "http"

    .line 31
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_5

    const-string v3, "https"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    .line 43
    :cond_4
    iget-object v0, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {v0, p1}, Lru/shoolopros/app/MainActivity;->openExternal(Landroid/net/Uri;)V

    return v4

    :cond_5
    :goto_1
    const-string v1, "sites.google.com"

    .line 32
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "googleusercontent.com"

    .line 33
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "gstatic.com"

    .line 34
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "googleapis.com"

    .line 35
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "yandex.ru"

    .line 36
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "yastatic.net"

    .line 37
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    .line 40
    :cond_6
    iget-object v0, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {v0, p1}, Lru/shoolopros/app/MainActivity;->openExternal(Landroid/net/Uri;)V

    return v4

    :cond_7
    :goto_2
    return v0
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 52
    iget-object v0, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/shoolopros/app/MainActivity;->showLoading(Z)V

    iget-object v0, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {v0, p2}, Lru/shoolopros/app/MainActivity;->onPageDone(Ljava/lang/String;)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 48
    iget-object p1, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lru/shoolopros/app/MainActivity;->showLoading(Z)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-eqz p4, :cond_0

    const-string p1, "http"

    .line 56
    invoke-virtual {p4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/shoolopros/app/BrowserClient;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {p1}, Lru/shoolopros/app/MainActivity;->showOffline()V

    :cond_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 20
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/shoolopros/app/BrowserClient;->handleUrl(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    .line 24
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/shoolopros/app/BrowserClient;->handleUrl(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method
