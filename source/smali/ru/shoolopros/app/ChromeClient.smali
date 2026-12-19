.class Lru/shoolopros/app/ChromeClient;
.super Landroid/webkit/WebChromeClient;
.source "BrowserClient.java"


# instance fields
.field private final activity:Lru/shoolopros/app/MainActivity;


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    .line 65
    iput-object p1, p0, Lru/shoolopros/app/ChromeClient;->activity:Lru/shoolopros/app/MainActivity;

    return-void
.end method


# virtual methods
.method public onGeolocationPermissionsShowPrompt(Ljava/lang/String;Landroid/webkit/GeolocationPermissions$Callback;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-interface {p2, p1, v0, v0}, Landroid/webkit/GeolocationPermissions$Callback;->invoke(Ljava/lang/String;ZZ)V

    return-void
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 1

    .line 73
    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    return-void
.end method

.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    .line 69
    iget-object p1, p0, Lru/shoolopros/app/ChromeClient;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {p1, p2}, Lru/shoolopros/app/MainActivity;->applyProgress(I)V

    return-void
.end method
