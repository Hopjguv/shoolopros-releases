.class Lru/shoolopros/app/ReloadClickListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/ReloadClickListener;->a:Lru/shoolopros/app/MainActivity;

    return-void
.end method

.method private close(Landroid/content/DialogInterface;)V
    .locals 0

    .line 294
    :try_start_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 293
    iget-object p2, p0, Lru/shoolopros/app/ReloadClickListener;->a:Lru/shoolopros/app/MainActivity;

    invoke-virtual {p2}, Lru/shoolopros/app/MainActivity;->reload()V

    invoke-direct {p0, p1}, Lru/shoolopros/app/ReloadClickListener;->close(Landroid/content/DialogInterface;)V

    return-void
.end method
