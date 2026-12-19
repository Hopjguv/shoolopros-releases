.class public Lru/shoolopros/app/ApkInstallListener;
.super Ljava/lang/Object;
.source "ApkInstallListener.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;


# direct methods
.method public constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/ApkInstallListener;->a:Lru/shoolopros/app/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lru/shoolopros/app/ApkInstallListener;->a:Lru/shoolopros/app/MainActivity;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/shoolopros/app/MainActivity;->installApk(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
