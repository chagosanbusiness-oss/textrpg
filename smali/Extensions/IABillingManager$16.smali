.class LExtensions/IABillingManager$16;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/BillingClientStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->startServiceConnection(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$executeOnSuccess:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$executeOnSuccess"
        }
    .end annotation

    .line 803
    iput-object p1, p0, LExtensions/IABillingManager$16;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$16;->val$executeOnSuccess:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBillingServiceDisconnected()V
    .locals 2

    .line 820
    iget-object v0, p0, LExtensions/IABillingManager$16;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$1702(LExtensions/IABillingManager;Z)Z

    return-void
.end method

.method public onBillingSetupFinished(Lcom/android/billingclient/api/BillingResult;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "billingResult"
        }
    .end annotation

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Setup finished. Response code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BillingManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 809
    iget-object v0, p0, LExtensions/IABillingManager$16;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$1702(LExtensions/IABillingManager;Z)Z

    .line 810
    iget-object v0, p0, LExtensions/IABillingManager$16;->val$executeOnSuccess:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 811
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 814
    :cond_0
    iget-object v0, p0, LExtensions/IABillingManager$16;->this$0:LExtensions/IABillingManager;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    invoke-static {v0, p1}, LExtensions/IABillingManager;->access$1802(LExtensions/IABillingManager;I)I

    return-void
.end method
