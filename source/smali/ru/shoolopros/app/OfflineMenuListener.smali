.class Lru/shoolopros/app/OfflineMenuListener;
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

    iput-object p1, p0, Lru/shoolopros/app/OfflineMenuListener;->a:Lru/shoolopros/app/MainActivity;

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
    iget-object v0, p0, Lru/shoolopros/app/OfflineMenuListener;->a:Lru/shoolopros/app/MainActivity;

    packed-switch p2, :pswitch_data_0

    return-void

    :pswitch_0
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->playGameOffline()V

    return-void

    :pswitch_1
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->refreshOfflineNow()V

    return-void

    :pswitch_2
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->toggleOfflineForce()V

    return-void

    :pswitch_3
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->openOfflineCopy()V

    return-void

    :pswitch_4
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->startUpdateCheck()V

    return-void

    :pswitch_5
    invoke-virtual {v0}, Lru/shoolopros/app/MainActivity;->openTeacherOffline()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
