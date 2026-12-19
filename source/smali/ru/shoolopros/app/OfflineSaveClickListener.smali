.class Lru/shoolopros/app/OfflineSaveClickListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/OfflineSaveClickListener;->a:Lru/shoolopros/app/MainActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    :try_start_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    iget-object v0, p0, Lru/shoolopros/app/OfflineSaveClickListener;->a:Lru/shoolopros/app/MainActivity;

    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->startOfflineSave()V

    return-void
.end method
