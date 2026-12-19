.class public Lru/shoolopros/app/UpdateProgressRunnable;
.super Ljava/lang/Object;
.source "UpdateProgressRunnable.java"
# interfaces
.implements Ljava/lang/Runnable;
# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;
.field private final msg:Ljava/lang/String;
# direct methods
.method public constructor <init>(Lru/shoolopros/app/MainActivity;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lru/shoolopros/app/UpdateProgressRunnable;->a:Lru/shoolopros/app/MainActivity;
    iput-object p2, p0, Lru/shoolopros/app/UpdateProgressRunnable;->msg:Ljava/lang/String;
    return-void
.end method
# virtual methods
.method public run()V
    .locals 2
    :try_start_0
    iget-object v0, p0, Lru/shoolopros/app/UpdateProgressRunnable;->a:Lru/shoolopros/app/MainActivity;
    if-nez v0, :cond_0
    return-void
    :cond_0
    iget-object v1, p0, Lru/shoolopros/app/UpdateProgressRunnable;->msg:Ljava/lang/String;
    invoke-virtual {v0, v1}, Lru/shoolopros/app/MainActivity;->updateUpdateProgress(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    return-void
.end method
