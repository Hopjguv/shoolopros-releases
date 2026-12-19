.class public Lru/shoolopros/app/ApkErrorRunnable;
.super Ljava/lang/Object;
.source "ApkErrorRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;

.field private final msg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/ApkErrorRunnable;->a:Lru/shoolopros/app/MainActivity;

    iput-object p2, p0, Lru/shoolopros/app/ApkErrorRunnable;->msg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lru/shoolopros/app/ApkErrorRunnable;->a:Lru/shoolopros/app/MainActivity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lru/shoolopros/app/ApkErrorRunnable;->msg:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
