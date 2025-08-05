.class LExtensions/IABillingManager$17;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->checkSubscriptions()V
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

    .line 855
    iput-object p1, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 859
    new-instance v0, LExtensions/IABillingManager$Subscription;

    iget-object v1, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    invoke-direct {v0, v1}, LExtensions/IABillingManager$Subscription;-><init>(LExtensions/IABillingManager;)V

    .line 861
    iget-object v1, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    invoke-static {v1}, LExtensions/IABillingManager;->access$1100(LExtensions/IABillingManager;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 863
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/SkuDetails;

    .line 864
    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "subs"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 866
    iget-object v3, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    invoke-static {v3}, LExtensions/IABillingManager;->access$1900(LExtensions/IABillingManager;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/billingclient/api/Purchase;

    .line 867
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getSku()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 868
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    .line 869
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 870
    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getSku()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, LExtensions/IABillingManager$Subscription;->ProductId:Ljava/lang/String;

    .line 872
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getOrderId()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, LExtensions/IABillingManager$Subscription;->OrderId:Ljava/lang/String;

    .line 873
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, LExtensions/IABillingManager$Subscription;->Token:Ljava/lang/String;

    .line 874
    invoke-virtual {v4}, Lcom/android/billingclient/api/Purchase;->getPurchaseTime()J

    move-result-wide v4

    iput-wide v4, v0, LExtensions/IABillingManager$Subscription;->nPurchaseTime:J

    .line 876
    iget-object v4, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    iget-wide v5, v0, LExtensions/IABillingManager$Subscription;->nPurchaseTime:J

    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getFreeTrialPeriod()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v5, v6, v7}, LExtensions/IABillingManager;->access$2000(LExtensions/IABillingManager;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, LExtensions/IABillingManager$Subscription;->ExpireFreeTrialPeriod:Ljava/lang/String;

    .line 877
    iget-object v4, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    iget-wide v5, v0, LExtensions/IABillingManager$Subscription;->nPurchaseTime:J

    invoke-virtual {v2}, Lcom/android/billingclient/api/SkuDetails;->getSubscriptionPeriod()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v5, v6, v7}, LExtensions/IABillingManager;->access$2000(LExtensions/IABillingManager;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, LExtensions/IABillingManager$Subscription;->ExpireSubscriptionPeriod:Ljava/lang/String;

    .line 879
    iget-object v4, p0, LExtensions/IABillingManager$17;->this$0:LExtensions/IABillingManager;

    invoke-static {v4}, LExtensions/IABillingManager;->access$2100(LExtensions/IABillingManager;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method
