.class LExtensions/IABillingManager$12;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->acknowledgeAsync(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$ID:I

.field final synthetic val$SkuType:Ljava/lang/String;

.field final synthetic val$purchaseToken:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$purchaseToken",
            "val$SkuType",
            "val$ID"
        }
    .end annotation

    .line 684
    iput-object p1, p0, LExtensions/IABillingManager$12;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$12;->val$purchaseToken:Ljava/lang/String;

    iput-object p3, p0, LExtensions/IABillingManager$12;->val$SkuType:Ljava/lang/String;

    iput p4, p0, LExtensions/IABillingManager$12;->val$ID:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAcknowledgePurchaseResponse(Lcom/android/billingclient/api/BillingResult;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "billingResult"
        }
    .end annotation

    .line 687
    iget-object v0, p0, LExtensions/IABillingManager$12;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    .line 688
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 689
    iget-object v0, p0, LExtensions/IABillingManager$12;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$1600(LExtensions/IABillingManager;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$12;->val$purchaseToken:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 692
    :cond_0
    iget-object v0, p0, LExtensions/IABillingManager$12;->this$0:LExtensions/IABillingManager;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, LExtensions/IABillingManager;->access$1200(LExtensions/IABillingManager;II)V

    .line 693
    :goto_0
    iget-object v0, p0, LExtensions/IABillingManager$12;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object v0

    iget-object v1, p0, LExtensions/IABillingManager$12;->val$purchaseToken:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    iget-object v2, p0, LExtensions/IABillingManager$12;->val$SkuType:Ljava/lang/String;

    iget v3, p0, LExtensions/IABillingManager$12;->val$ID:I

    invoke-interface {v0, v1, p1, v2, v3}, LExtensions/IABillingManager$BillingUpdatesListener;->OnAcknowledgeFinished(Ljava/lang/String;ILjava/lang/String;I)V

    return-void
.end method
