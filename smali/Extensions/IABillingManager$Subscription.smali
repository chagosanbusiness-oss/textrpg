.class LExtensions/IABillingManager$Subscription;
.super Ljava/lang/Object;
.source "IABillingManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LExtensions/IABillingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Subscription"
.end annotation


# instance fields
.field ExpireFreeTrialPeriod:Ljava/lang/String;

.field ExpireSubscriptionPeriod:Ljava/lang/String;

.field OrderId:Ljava/lang/String;

.field ProductId:Ljava/lang/String;

.field Token:Ljava/lang/String;

.field nPurchaseTime:J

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

    .line 110
    iput-object p1, p0, LExtensions/IABillingManager$Subscription;->this$0:LExtensions/IABillingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
