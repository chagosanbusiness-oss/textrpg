.class LExtensions/IABillingManager$1;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;-><init>(Landroid/app/Activity;Ljava/lang/String;LExtensions/IABillingManager$BillingUpdatesListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    .line 140
    iput-object p1, p0, LExtensions/IABillingManager$1;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 143
    iget-object v0, p0, LExtensions/IABillingManager$1;->this$0:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->queryPurchaseDetails()V

    const-string v0, "BillingManager"

    const-string v1, "Setup successful. Querying purchase."

    .line 144
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    iget-object v0, p0, LExtensions/IABillingManager$1;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, LExtensions/IABillingManager$BillingUpdatesListener;->OnClientSetupFinished(I)V

    .line 146
    iget-object v0, p0, LExtensions/IABillingManager$1;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$102(LExtensions/IABillingManager;Z)Z

    return-void
.end method
