.class Lru/shoolopros/app/QuickButtonListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final a:Lru/shoolopros/app/MainActivity;

.field private final action:I


# direct methods
.method constructor <init>(Lru/shoolopros/app/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/shoolopros/app/QuickButtonListener;->a:Lru/shoolopros/app/MainActivity;

    iput p2, p0, Lru/shoolopros/app/QuickButtonListener;->action:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget v0, p0, Lru/shoolopros/app/QuickButtonListener;->action:I

    iget-object v1, p0, Lru/shoolopros/app/QuickButtonListener;->a:Lru/shoolopros/app/MainActivity;

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    invoke-virtual {v1}, Lru/shoolopros/app/MainActivity;->playGameOffline()V

    return-void

    :pswitch_1
    invoke-virtual {v1}, Lru/shoolopros/app/MainActivity;->manualUpdateCheck()V

    return-void

    :pswitch_2
    invoke-virtual {v1}, Lru/shoolopros/app/MainActivity;->onOfflineModeButton()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
