.class Lru/shoolopros/app/BrowserKeyListener;
.super Ljava/lang/Object;
.source "BrowserClient.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field private final activity:Lru/shoolopros/app/MainActivity;


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lru/shoolopros/app/BrowserKeyListener;->activity:Lru/shoolopros/app/MainActivity;

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 90
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 91
    :cond_0
    iget-object p1, p0, Lru/shoolopros/app/BrowserKeyListener;->activity:Lru/shoolopros/app/MainActivity;

    invoke-virtual {p1, p2}, Lru/shoolopros/app/MainActivity;->handleTvKey(I)Z

    move-result p1

    return p1
.end method
