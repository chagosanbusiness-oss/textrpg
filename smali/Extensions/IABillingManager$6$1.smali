.class LExtensions/IABillingManager$6$1;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/SkuDetailsResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/IABillingManager$6;


# direct methods
.method constructor <init>(LExtensions/IABillingManager$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 483
    iput-object p1, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSkuDetailsResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "billingResult",
            "skuDetailsList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/SkuDetails;",
            ">;)V"
        }
    .end annotation

    .line 488
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const-string v1, "BillingManager"

    if-eqz v0, :cond_0

    .line 489
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsuccessful query for type: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object v2, v2, LExtensions/IABillingManager$6;->val$billingType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Error code: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 489
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_1

    .line 492
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 493
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/SkuDetails;

    .line 494
    iget-object v3, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object v3, v3, LExtensions/IABillingManager$6;->this$0:LExtensions/IABillingManager;

    invoke-static {v3}, LExtensions/IABillingManager;->access$1100(LExtensions/IABillingManager;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getSku()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 496
    :cond_1
    :goto_1
    iget-object v0, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object v0, v0, LExtensions/IABillingManager$6;->val$executeWhenFinished:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    .line 497
    iget-object p1, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object p1, p1, LExtensions/IABillingManager$6;->val$executeWhenFinished:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 500
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_3

    const-string p2, "sku error: sku not found"

    .line 501
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    iget-object p2, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object p2, p2, LExtensions/IABillingManager$6;->this$0:LExtensions/IABillingManager;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    const/4 v0, -0x1

    invoke-static {p2, p1, v0}, LExtensions/IABillingManager;->access$1200(LExtensions/IABillingManager;II)V

    goto :goto_2

    :cond_3
    const-string p2, "storing sku list locally"

    .line 505
    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    iget-object p2, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object p2, p2, LExtensions/IABillingManager$6;->this$0:LExtensions/IABillingManager;

    const/4 v0, 0x0

    invoke-static {p2, v0}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    .line 507
    iget-object p2, p0, LExtensions/IABillingManager$6$1;->this$1:LExtensions/IABillingManager$6;

    iget-object p2, p2, LExtensions/IABillingManager$6;->this$0:LExtensions/IABillingManager;

    invoke-static {p2}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    invoke-interface {p2, p1}, LExtensions/IABillingManager$BillingUpdatesListener;->OnQuerySkuDetailsFinished(I)V

    :goto_2
    return-void
.end method
