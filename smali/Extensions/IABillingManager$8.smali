.class LExtensions/IABillingManager$8;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/ConsumeResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->consumeAsync(Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:LExtensions/IABillingManager;

.field final synthetic val$ID:I

.field final synthetic val$SkuType:Ljava/lang/String;


# direct methods
.method constructor <init>(LExtensions/IABillingManager;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            "this$0",
            "val$SkuType",
            "val$ID"
        }
    .end annotation

    .line 557
    iput-object p1, p0, LExtensions/IABillingManager$8;->this$0:LExtensions/IABillingManager;

    iput-object p2, p0, LExtensions/IABillingManager$8;->val$SkuType:Ljava/lang/String;

    iput p3, p0, LExtensions/IABillingManager$8;->val$ID:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConsumeResponse(Lcom/android/billingclient/api/BillingResult;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "billingresult",
            "purchaseToken"
        }
    .end annotation

    .line 560
    iget-object v0, p0, LExtensions/IABillingManager$8;->this$0:LExtensions/IABillingManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, LExtensions/IABillingManager;->access$802(LExtensions/IABillingManager;Z)Z

    .line 561
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 562
    iget-object v0, p0, LExtensions/IABillingManager$8;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$1300(LExtensions/IABillingManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 563
    iget-object v0, p0, LExtensions/IABillingManager$8;->this$0:LExtensions/IABillingManager;

    invoke-static {v0}, LExtensions/IABillingManager;->access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    iget-object v1, p0, LExtensions/IABillingManager$8;->val$SkuType:Ljava/lang/String;

    iget v2, p0, LExtensions/IABillingManager$8;->val$ID:I

    invoke-interface {v0, p2, p1, v1, v2}, LExtensions/IABillingManager$BillingUpdatesListener;->OnConsumeFinished(Ljava/lang/String;ILjava/lang/String;I)V

    goto :goto_0

    .line 566
    :cond_0
    iget-object p2, p0, LExtensions/IABillingManager$8;->this$0:LExtensions/IABillingManager;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    iget v0, p0, LExtensions/IABillingManager$8;->val$ID:I

    invoke-static {p2, p1, v0}, LExtensions/IABillingManager;->access$1200(LExtensions/IABillingManager;II)V

    :goto_0
    return-void
.end method
