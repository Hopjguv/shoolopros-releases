.class Lru/shoolopros/app/GameDownloadHelper;
.super Ljava/lang/Object;
.source "MainActivity.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static refresh(Lru/shoolopros/app/MainActivity;)V
    .locals 3

    :try_start_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    new-instance v0, Lru/shoolopros/app/GameDownloadThread;

    invoke-direct {v0, p0}, Lru/shoolopros/app/GameDownloadThread;-><init>(Lru/shoolopros/app/MainActivity;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
