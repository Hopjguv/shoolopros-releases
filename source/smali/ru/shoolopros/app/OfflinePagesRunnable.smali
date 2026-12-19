.class public Lru/shoolopros/app/OfflinePagesRunnable;
.super Ljava/lang/Object;
.source "OfflinePagesRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;

.field private final which:I


# direct methods
.method public constructor <init>(Lru/shoolopros/app/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/OfflinePagesRunnable;->a:Lru/shoolopros/app/MainActivity;

    iput p2, p0, Lru/shoolopros/app/OfflinePagesRunnable;->which:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lru/shoolopros/app/OfflinePagesRunnable;->a:Lru/shoolopros/app/MainActivity;

    if-eqz v0, :cond_0

    iget v1, p0, Lru/shoolopros/app/OfflinePagesRunnable;->which:I

    invoke-virtual {v0, v1}, Lru/shoolopros/app/MainActivity;->openOfflinePage(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
