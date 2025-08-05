.class LExtensions/IABillingManager$11$1;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/PurchaseHistoryResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:LExtensions/IABillingManager$11;


# direct methods
.method constructor <init>(LExtensions/IABillingManager$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    .line 614
    iput-object p1, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPurchaseHistoryResponse(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "billingResult",
            "purchasesHistoryList"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/PurchaseHistoryRecord;",
            ">;)V"
        }
    .end annotation

    .line 618
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-eqz p2, :cond_0

    .line 619
    iget-object v0, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object v0, v0, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$1500(LExtensions/IABillingManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 620
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->val$executeWhenFinished:Ljava/lang/Runnable;

    if-eqz p2, :cond_1

    .line 621
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->val$executeWhenFinished:Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 624
    :cond_0
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-static {p2, v1}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    .line 625
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "queryPurchases() got an error response code: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "BillingManager"

    .line 625
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    const/4 v2, -0x1

    invoke-static {p2, v0, v2}, LExtensions/IABillingManager;->access$1200(LExtensions/IABillingManager;II)V

    .line 630
    :cond_1
    :goto_0
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->val$executeWhenFinished:Ljava/lang/Runnable;

    if-nez p2, :cond_2

    .line 631
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-static {p2, v1}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    .line 632
    iget-object p2, p0, LExtensions/IABillingManager$11$1;->this$1:LExtensions/IABillingManager$11;

    iget-object p2, p2, LExtensions/IABillingManager$11;->this$0:LExtensions/IABillingManager;

    invoke-static {p2}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object p2

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    invoke-interface {p2, p1}, LExtensions/IABillingManager$BillingUpdatesListener;->OnQueryHistoryFinished(I)V

    :cond_2
    return-void
.end method
