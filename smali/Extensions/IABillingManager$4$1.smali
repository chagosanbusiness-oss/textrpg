.class LExtensions/IABillingManager$4$1;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/IABillingManager$4;


# direct methods
.method constructor <init>(LExtensions/IABillingManager$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 396
    iput-object p1, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onQueryPurchasesResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "billingResult",
            "purchaseList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 401
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const-string v1, "BillingManager"

    if-eqz v0, :cond_0

    .line 402
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unsuccessful query for type: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object v0, v0, LExtensions/IABillingManager$4;->val$billingType:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Error code: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 402
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_2

    .line 405
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 406
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    .line 407
    iget-object v2, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object v2, v2, LExtensions/IABillingManager$4;->this$0:LExtensions/IABillingManager;

    invoke-static {v2, v0}, LExtensions/IABillingManager;->access$700(LExtensions/IABillingManager;Lcom/android/billingclient/api/Purchase;)V

    goto :goto_0

    :cond_1
    const-string p2, "storing purchase list locally"

    .line 408
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    :cond_2
    :goto_1
    iget-object p2, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object p2, p2, LExtensions/IABillingManager$4;->val$executeWhenFinished:Ljava/lang/Runnable;

    if-eqz p2, :cond_3

    .line 411
    iget-object p1, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object p1, p1, LExtensions/IABillingManager$4;->val$executeWhenFinished:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 414
    :cond_3
    iget-object p2, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object p2, p2, LExtensions/IABillingManager$4;->this$0:LExtensions/IABillingManager;

    const/4 v0, 0x0

    invoke-static {p2, v0}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    const-string p2, "Query purchases ended ..."

    .line 415
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    iget-object p2, p0, LExtensions/IABillingManager$4$1;->this$1:LExtensions/IABillingManager$4;

    iget-object p2, p2, LExtensions/IABillingManager$4;->this$0:LExtensions/IABillingManager;

    invoke-static {p2}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    invoke-interface {p2, p1}, LExtensions/IABillingManager$BillingUpdatesListener;->OnQueryPurchasesFinished(I)V

    return-void
.end method
