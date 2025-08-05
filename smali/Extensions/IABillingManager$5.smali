.class LExtensions/IABillingManager$5;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = LExtensions/IABillingManager;->querySkuDetails()V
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

    .line 435
    iput-object p1, p0, LExtensions/IABillingManager$5;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 438
    invoke-static {}, LExtensions/IABillingManager;->access$900()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, LExtensions/IABillingManager;->access$900()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 439
    invoke-static {}, LExtensions/IABillingManager;->access$900()Ljava/util/List;

    move-result-object v0

    .line 440
    invoke-static {}, Lcom/android/billingclient/api/SkuDetailsParams;->newBuilder()Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v1

    .line 441
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setSkusList(Ljava/util/List;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v0

    const-string v2, "inapp"

    invoke-virtual {v0, v2}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setType(Ljava/lang/String;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    .line 442
    iget-object v0, p0, LExtensions/IABillingManager$5;->this$0:LExtensions/IABillingManager;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, LExtensions/IABillingManager;->access$1000(LExtensions/IABillingManager;Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
