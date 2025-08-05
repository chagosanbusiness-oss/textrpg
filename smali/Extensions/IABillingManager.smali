.class public LExtensions/IABillingManager;
.super Ljava/lang/Object;
.source "IABillingManager.java"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/IABillingManager$BillingUpdatesListener;,
        LExtensions/IABillingManager$ServiceConnectedListener;,
        LExtensions/IABillingManager$Subscription;
    }
.end annotation


# static fields
.field public static final BAD_RESPONSE:I = -0x2712

.field private static BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String; = ""

.field public static final BILLING_MANAGER_NOT_INITIALIZED:I = -0x1

.field public static final ERROR_BASE:I = -0x2710

.field public static final INVALID_CONSUMPTION:I = -0x271a

.field private static IN_APP_SKU:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MISSING_TOKEN:I = -0x2717

.field private static final REGEX:Ljava/lang/String; = "^P((\\d)*Y)?((\\d)*M)?((\\d)*W)?((\\d)*D)?"

.field public static final REMOTE_EXCEPTION:I = -0x2711

.field public static final SEND_INTENT_FAILED:I = -0x2714

.field public static final SUBSCRIPTIONS_NOT_AVAILABLE:I = -0x2719

.field private static SUBSCRIPTIONS_SKU:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUBSCRIPTION_UPDATE_NOT_AVAILABLE:I = -0x271b

.field private static final TAG:Ljava/lang/String; = "BillingManager"

.field public static final UNKNOWN_ERROR:I = -0x2718

.field public static final UNKNOWN_PURCHASE_RESPONSE:I = -0x2716

.field public static final USER_CANCELLED:I = -0x2715

.field public static final VERIFICATION_FAILED:I = -0x2713


# instance fields
.field private isDoing:Z

.field private isStarted:Z

.field private lastID:I

.field private lastType:Ljava/lang/String;

.field private final mActivity:Landroid/app/Activity;

.field private mBillingClient:Lcom/android/billingclient/api/BillingClient;

.field private mBillingClientResponseCode:I

.field private final mBillingUpdatesListener:LExtensions/IABillingManager$BillingUpdatesListener;

.field private mContext:Landroid/content/Context;

.field private mHistoryRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/PurchaseHistoryRecord;",
            ">;"
        }
    .end annotation
.end field

.field private mIsServiceConnected:Z

.field private mPurchases:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;"
        }
    .end annotation
.end field

.field private mSkuDetails:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/android/billingclient/api/SkuDetails;",
            ">;"
        }
    .end annotation
.end field

.field private mSubscriptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "LExtensions/IABillingManager$Subscription;",
            ">;"
        }
    .end annotation
.end field

.field private mTokensToBeAcknowledged:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTokensToBeConsumed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private obfuscateAccountId:Ljava/lang/String;

.field private obfuscateProfileId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;LExtensions/IABillingManager$BillingUpdatesListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10
        }
        names = {
            "activity",
            "base64EncodedPublicKey",
            "updatesListener"
        }
    .end annotation

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    .line 93
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    const/4 v0, -0x1

    .line 106
    iput v0, p0, LExtensions/IABillingManager;->mBillingClientResponseCode:I

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    const-string v0, "BillingManager"

    const-string v1, "Creating Billing client."

    .line 132
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 133
    iput-boolean v1, p0, LExtensions/IABillingManager;->isStarted:Z

    .line 134
    iput-object p1, p0, LExtensions/IABillingManager;->mActivity:Landroid/app/Activity;

    .line 135
    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, LExtensions/IABillingManager;->mContext:Landroid/content/Context;

    .line 136
    sput-object p2, LExtensions/IABillingManager;->BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

    .line 137
    iput-object p3, p0, LExtensions/IABillingManager;->mBillingUpdatesListener:LExtensions/IABillingManager$BillingUpdatesListener;

    .line 138
    invoke-static {p1}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingClient$Builder;->enablePendingPurchases()Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object p1

    iput-object p1, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    const-string p1, "Starting setup."

    .line 139
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    new-instance p1, LExtensions/IABillingManager$1;

    invoke-direct {p1, p0}, LExtensions/IABillingManager$1;-><init>(LExtensions/IABillingManager;)V

    invoke-virtual {p0, p1}, LExtensions/IABillingManager;->startServiceConnection(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$000(LExtensions/IABillingManager;)LExtensions/IABillingManager$BillingUpdatesListener;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mBillingUpdatesListener:LExtensions/IABillingManager$BillingUpdatesListener;

    return-object p0
.end method

.method static synthetic access$1000(LExtensions/IABillingManager;Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2, p3}, LExtensions/IABillingManager;->querySkuDetailsAsync(Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$102(LExtensions/IABillingManager;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, LExtensions/IABillingManager;->isStarted:Z

    return p1
.end method

.method static synthetic access$1100(LExtensions/IABillingManager;)Ljava/util/LinkedHashMap;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static synthetic access$1200(LExtensions/IABillingManager;II)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2}, LExtensions/IABillingManager;->logErrorType(II)V

    return-void
.end method

.method static synthetic access$1300(LExtensions/IABillingManager;)Ljava/util/Set;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mTokensToBeConsumed:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1400(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2}, LExtensions/IABillingManager;->queryPurchaseHistoryAsync(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1500(LExtensions/IABillingManager;)Ljava/util/List;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1600(LExtensions/IABillingManager;)Ljava/util/Set;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mTokensToBeAcknowledged:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1702(LExtensions/IABillingManager;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, LExtensions/IABillingManager;->mIsServiceConnected:Z

    return p1
.end method

.method static synthetic access$1802(LExtensions/IABillingManager;I)I
    .locals 0

    .line 68
    iput p1, p0, LExtensions/IABillingManager;->mBillingClientResponseCode:I

    return p1
.end method

.method static synthetic access$1900(LExtensions/IABillingManager;)Ljava/util/List;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2000(LExtensions/IABillingManager;JLjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2, p3}, LExtensions/IABillingManager;->parseDuration(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$202(LExtensions/IABillingManager;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    iput-object p1, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2100(LExtensions/IABillingManager;)Ljava/util/List;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(LExtensions/IABillingManager;)Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->obfuscateAccountId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(LExtensions/IABillingManager;)Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->obfuscateProfileId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(LExtensions/IABillingManager;)Lcom/android/billingclient/api/BillingClient;
    .locals 0

    .line 68
    iget-object p0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    return-object p0
.end method

.method static synthetic access$600(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2}, LExtensions/IABillingManager;->queryPurchasesAsync(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$700(LExtensions/IABillingManager;Lcom/android/billingclient/api/Purchase;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, LExtensions/IABillingManager;->handleBillingPurchase(Lcom/android/billingclient/api/Purchase;)V

    return-void
.end method

.method static synthetic access$802(LExtensions/IABillingManager;Z)Z
    .locals 0

    .line 68
    iput-boolean p1, p0, LExtensions/IABillingManager;->isDoing:Z

    return p1
.end method

.method static synthetic access$900()Ljava/util/List;
    .locals 1

    .line 68
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    return-object v0
.end method

.method private acknowledgeAsync(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "purchaseToken",
            "SkuType",
            "ID"
        }
    .end annotation

    .line 673
    iget-object v0, p0, LExtensions/IABillingManager;->mTokensToBeAcknowledged:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 674
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mTokensToBeAcknowledged:Ljava/util/Set;

    goto :goto_0

    .line 675
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "BillingManager"

    const-string p2, "Token was already scheduled to be consumed - skipping..."

    .line 676
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 679
    :cond_1
    :goto_0
    iget-object v0, p0, LExtensions/IABillingManager;->mTokensToBeAcknowledged:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 680
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 681
    iput p3, p0, LExtensions/IABillingManager;->lastID:I

    .line 682
    iput-object p2, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    .line 684
    new-instance v0, LExtensions/IABillingManager$12;

    invoke-direct {v0, p0, p1, p2, p3}, LExtensions/IABillingManager$12;-><init>(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/String;I)V

    .line 698
    new-instance p2, LExtensions/IABillingManager$13;

    invoke-direct {p2, p0, p1, v0}, LExtensions/IABillingManager$13;-><init>(LExtensions/IABillingManager;Ljava/lang/String;Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;)V

    .line 710
    invoke-direct {p0, p2}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method private computeValidTime(JIII)J
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "time",
            "years",
            "months",
            "days"
        }
    .end annotation

    .line 1257
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 1258
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p1, 0x1

    .line 1259
    invoke-virtual {v0, p1, p3}, Ljava/util/Calendar;->add(II)V

    const/4 p1, 0x2

    .line 1260
    invoke-virtual {v0, p1, p4}, Ljava/util/Calendar;->add(II)V

    const/4 p1, 0x5

    .line 1261
    invoke-virtual {v0, p1, p5}, Ljava/util/Calendar;->add(II)V

    const/16 p1, 0xb

    const/4 p2, 0x0

    .line 1262
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->add(II)V

    const/16 p1, 0xc

    .line 1263
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    .line 1264
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xe

    .line 1265
    invoke-virtual {v0, p1, p2}, Ljava/util/Calendar;->set(II)V

    .line 1266
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    return-wide p1
.end method

.method private consumeAsync(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "purchaseToken",
            "SkuType",
            "ID"
        }
    .end annotation

    .line 537
    iget-object v0, p0, LExtensions/IABillingManager;->mTokensToBeConsumed:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 538
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mTokensToBeConsumed:Ljava/util/Set;

    goto :goto_0

    .line 539
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 540
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    .line 541
    new-instance p3, LExtensions/IABillingManager$7;

    invoke-direct {p3, p0, p1}, LExtensions/IABillingManager$7;-><init>(LExtensions/IABillingManager;Ljava/lang/String;)V

    .line 548
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3a98

    add-long/2addr v0, v2

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    const-string p1, "BillingManager"

    const-string p2, "Token was already scheduled to be consumed - skipping..."

    .line 549
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 552
    :cond_1
    :goto_0
    iget-object v0, p0, LExtensions/IABillingManager;->mTokensToBeConsumed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 553
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 554
    iput p3, p0, LExtensions/IABillingManager;->lastID:I

    .line 555
    iput-object p2, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    .line 557
    new-instance v0, LExtensions/IABillingManager$8;

    invoke-direct {v0, p0, p2, p3}, LExtensions/IABillingManager$8;-><init>(LExtensions/IABillingManager;Ljava/lang/String;I)V

    .line 572
    new-instance p2, LExtensions/IABillingManager$9;

    invoke-direct {p2, p0, p1, v0}, LExtensions/IABillingManager$9;-><init>(LExtensions/IABillingManager;Ljava/lang/String;Lcom/android/billingclient/api/ConsumeResponseListener;)V

    .line 581
    invoke-direct {p0, p2}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method private executeServiceRequest(Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "runnable"
        }
    .end annotation

    .line 826
    iget-boolean v0, p0, LExtensions/IABillingManager;->mIsServiceConnected:Z

    if-eqz v0, :cond_0

    .line 827
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 831
    :cond_0
    invoke-virtual {p0, p1}, LExtensions/IABillingManager;->startServiceConnection(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private getListSku(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 166
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 168
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private handleBillingPurchase(Lcom/android/billingclient/api/Purchase;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "purchase"
        }
    .end annotation

    .line 359
    sget-object v0, LExtensions/IABillingManager;->BASE_64_ENCODED_PUBLIC_KEY:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getOriginalJson()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getSignature()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, LExtensions/IABillingManager;->verifyValidSignature(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "BillingManager"

    if-nez v0, :cond_0

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Got a purchase: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; but signature is bad. Skipping..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 364
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Got a verified purchase: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private logErrorType(II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "responseCode",
            "ID"
        }
    .end annotation

    const/4 v0, 0x0

    .line 910
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    const/16 v1, -0x2710

    const/16 v2, 0x11

    const-string v3, "BillingManager"

    if-eq p1, v2, :cond_1

    const/16 v2, 0x64

    if-eq p1, v2, :cond_0

    packed-switch p1, :pswitch_data_0

    const-string p1, "Billing unavailable. Please check your device."

    .line 973
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :pswitch_0
    const/16 v0, 0x8

    const-string p1, "Failure to consume since item is not owned."

    .line 958
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_1
    const/4 v0, 0x7

    const-string p1, "Failure to purchase since item is already owned"

    .line 953
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_2
    const/16 v0, -0x2716

    const-string p1, "Fatal error during flow process action"

    .line 948
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_3
    const/4 v0, 0x4

    const-string p1, "Product is not available for purchase"

    .line 943
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_4
    const/4 v0, 0x3

    const-string p1, "Billing unavailable. Make sure your Google Play app is setup correctly"

    .line 917
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_5
    const/16 v0, -0x2714

    const-string p1, "Billing error, no Internet."

    .line 938
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_6
    const/16 v0, -0x2715

    const-string p1, "User has cancelled Purchase!"

    .line 933
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_7
    const-string p1, "Setup successful!"

    .line 928
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_8
    const/16 v0, -0x2711

    const-string p1, "Billing service disconnected."

    .line 923
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_0
    const-string p1, "Read inventory or sku details first."

    .line 968
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/16 v0, -0x2710

    goto :goto_1

    :cond_1
    const-string p1, "No Purchase available or pending."

    .line 963
    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x11

    .line 976
    :goto_1
    iget-object v1, p0, LExtensions/IABillingManager;->mBillingUpdatesListener:LExtensions/IABillingManager$BillingUpdatesListener;

    invoke-interface {v1, v0, p1, p2}, LExtensions/IABillingManager$BillingUpdatesListener;->OnBillingError(ILjava/lang/String;I)V

    return-void

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private parseDuration(JLjava/lang/String;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "days",
            "duration"
        }
    .end annotation

    const-string v0, "^P((\\d)*Y)?((\\d)*M)?((\\d)*W)?((\\d)*D)?"

    .line 1230
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 1231
    invoke-virtual {v0, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p3

    move-wide v1, p1

    .line 1233
    :goto_0
    invoke-virtual {p3}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    .line 1235
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    .line 1237
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, LExtensions/IABillingManager;->computeValidTime(JIII)J

    move-result-wide v1

    :cond_0
    move-wide v4, v1

    const/4 p1, 0x3

    .line 1239
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v6, 0x0

    const/4 p1, 0x4

    .line 1241
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    const/4 v8, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, LExtensions/IABillingManager;->computeValidTime(JIII)J

    move-result-wide v4

    :cond_1
    move-wide v7, v4

    const/4 p1, 0x5

    .line 1243
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x7

    if-eqz p1, :cond_2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 p1, 0x6

    .line 1245
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    mul-int/lit8 v11, p1, 0x7

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, LExtensions/IABillingManager;->computeValidTime(JIII)J

    move-result-wide v0

    move-wide v3, v0

    goto :goto_1

    :cond_2
    move-wide v3, v7

    .line 1247
    :goto_1
    invoke-virtual {p3, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 p1, 0x8

    .line 1249
    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v7

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, LExtensions/IABillingManager;->computeValidTime(JIII)J

    move-result-wide v1

    goto :goto_0

    :cond_3
    move-wide v1, v3

    goto :goto_0

    .line 1253
    :cond_4
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private queryPurchaseHistoryAsync(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "skuType",
            "executeWhenFinished"
        }
    .end annotation

    .line 610
    new-instance v0, LExtensions/IABillingManager$11;

    invoke-direct {v0, p0, p1, p2}, LExtensions/IABillingManager$11;-><init>(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 638
    invoke-direct {p0, v0}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method private queryPurchasesAsync(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "billingType",
            "executeWhenFinished"
        }
    .end annotation

    .line 392
    new-instance v0, LExtensions/IABillingManager$4;

    invoke-direct {v0, p0, p1, p2}, LExtensions/IABillingManager$4;-><init>(LExtensions/IABillingManager;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 421
    invoke-direct {p0, v0}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method private querySkuDetailsAsync(Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "params",
            "billingType",
            "executeWhenFinished"
        }
    .end annotation

    .line 479
    new-instance v0, LExtensions/IABillingManager$6;

    invoke-direct {v0, p0, p1, p2, p3}, LExtensions/IABillingManager$6;-><init>(LExtensions/IABillingManager;Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 513
    invoke-direct {p0, v0}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    return-void
.end method

.method private verifyValidSignature(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "base64PublicKey",
            "signedData",
            "signature"
        }
    .end annotation

    .line 842
    invoke-static {p1, p2, p3}, LUtil/Security;->verifyPurchase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public areSubscriptionsSupported()Z
    .locals 3

    .line 256
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    const-string v1, "subscriptions"

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->isFeatureSupported(Ljava/lang/String;)Lcom/android/billingclient/api/BillingResult;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    if-eqz v1, :cond_0

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "areSubscriptionsSupported() got an error response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BillingManager"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    :cond_0
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public checkSubscriptions()V
    .locals 1

    .line 847
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 848
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 850
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    if-nez v0, :cond_0

    .line 851
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    goto :goto_0

    .line 853
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 855
    :goto_0
    new-instance v0, LExtensions/IABillingManager$17;

    invoke-direct {v0, p0}, LExtensions/IABillingManager$17;-><init>(LExtensions/IABillingManager;)V

    .line 888
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method

.method public destroy()V
    .locals 2

    const-string v0, "BillingManager"

    const-string v1, "Destroying the manager."

    .line 987
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 990
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->endConnection()V

    const/4 v0, 0x0

    .line 991
    iput-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    :cond_0
    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 980
    iget-object v0, p0, LExtensions/IABillingManager;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public getIndexfromIDs(Ljava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1119
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1120
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1121
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1122
    iget-object p1, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1

    :cond_1
    return v1
.end method

.method public getInventorySize()I
    .locals 1

    .line 1153
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_0

    .line 1155
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getLastOperationID()I
    .locals 1

    .line 245
    iget v0, p0, LExtensions/IABillingManager;->lastID:I

    return v0
.end method

.method public getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 1168
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 1169
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 1171
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    if-ne p1, v1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPurchaseDetailsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;"
        }
    .end annotation

    .line 237
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    return-object v0
.end method

.method public getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 1200
    iget-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 1201
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 1203
    iget-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/PurchaseHistoryRecord;

    if-ne p1, v1, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPurchaseHistoryList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/PurchaseHistoryRecord;",
            ">;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    return-object v0
.end method

.method public getPurchaseHistorySize()I
    .locals 1

    .line 1217
    iget-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 1219
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPurchaseSize()I
    .locals 1

    .line 1185
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 1187
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "index"
        }
    .end annotation

    .line 1136
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 1137
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 1139
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-ne p1, v1, :cond_0

    .line 1143
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/billingclient/api/SkuDetails;

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSkuDetailsList()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/billingclient/api/SkuDetails;",
            ">;"
        }
    .end annotation

    .line 233
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method public getSubscriptionExpireEndingTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1094
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1095
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/IABillingManager$Subscription;

    .line 1096
    iget-object v2, v1, LExtensions/IABillingManager$Subscription;->ProductId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1098
    iget-object p1, v1, LExtensions/IABillingManager$Subscription;->ExpireSubscriptionPeriod:Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public getSubscriptionExpireFreeTrialTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1107
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1108
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/IABillingManager$Subscription;

    .line 1109
    iget-object v2, v1, LExtensions/IABillingManager$Subscription;->ProductId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1111
    iget-object p1, v1, LExtensions/IABillingManager$Subscription;->ExpireFreeTrialPeriod:Ljava/lang/String;

    return-object p1

    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method public hasAcknowledged(Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1047
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1048
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1049
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1050
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public hasCanceled(Ljava/lang/String;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1022
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1023
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1024
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1025
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    .line 1026
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->isAutoRenewing()Z

    move-result v2

    if-nez v2, :cond_0

    return v4

    :cond_1
    return v1
.end method

.method public hasConsumed(Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1035
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 1036
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1037
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public hasPurchased(Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 999
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1000
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1001
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1002
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    return v3

    :cond_1
    return v1
.end method

.method public hasRefunded(Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1011
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1012
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 1013
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1014
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_0

    return v3

    :cond_1
    return v1
.end method

.method public initiateAcknowledgeFlow(Ljava/lang/String;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "skuId",
            "ID"
        }
    .end annotation

    .line 648
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    const/4 v0, 0x0

    .line 651
    iget-object v1, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 653
    iget-object v1, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 655
    iget-object v1, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/SkuDetails;

    invoke-virtual {v1}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v1

    .line 656
    iget-object v2, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/billingclient/api/Purchase;

    if-eqz v3, :cond_0

    .line 657
    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 658
    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v0

    .line 659
    invoke-virtual {v3}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v4

    :cond_1
    if-nez v4, :cond_3

    .line 664
    invoke-direct {p0, v0, v1, p2}, LExtensions/IABillingManager;->acknowledgeAsync(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    const/16 p1, 0x64

    const/4 p2, -0x1

    .line 667
    invoke-direct {p0, p1, p2}, LExtensions/IABillingManager;->logErrorType(II)V

    :cond_3
    :goto_0
    return-void
.end method

.method public initiateConsumeFlow(Ljava/lang/String;I)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "skuId",
            "ID"
        }
    .end annotation

    .line 522
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 524
    :cond_0
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 525
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 526
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/SkuDetails;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v0

    .line 527
    iget-object v1, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/billingclient/api/Purchase;

    .line 528
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 529
    invoke-virtual {v2}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0, p2}, LExtensions/IABillingManager;->consumeAsync(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public initiatePurchaseFlow(Landroid/app/Activity;Lcom/android/billingclient/api/SkuDetails;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10
        }
        names = {
            "activity",
            "details"
        }
    .end annotation

    .line 288
    invoke-virtual {p2}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "inapp"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 289
    invoke-virtual {p2}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "subs"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, LExtensions/IABillingManager;->areSubscriptionsSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 290
    :cond_0
    new-instance v0, LExtensions/IABillingManager$2;

    invoke-direct {v0, p0, p2, p1}, LExtensions/IABillingManager$2;-><init>(LExtensions/IABillingManager;Lcom/android/billingclient/api/SkuDetails;Landroid/app/Activity;)V

    .line 333
    invoke-direct {p0, v0}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public initiatePurchaseFlow(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10
        }
        names = {
            "activity",
            "skuId",
            "ID"
        }
    .end annotation

    .line 272
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 273
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 274
    iput p3, p0, LExtensions/IABillingManager;->lastID:I

    .line 275
    iget-object p3, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/billingclient/api/SkuDetails;

    .line 276
    invoke-virtual {p0, p1, p2}, LExtensions/IABillingManager;->initiatePurchaseFlow(Landroid/app/Activity;Lcom/android/billingclient/api/SkuDetails;)V

    :cond_0
    return-void
.end method

.method public initiateUpDowngradeFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "activity",
            "skuOldId",
            "skuNewId",
            "proration",
            "ID"
        }
    .end annotation

    .line 754
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 755
    iput p5, p0, LExtensions/IABillingManager;->lastID:I

    const-string p5, "subs"

    .line 756
    iput-object p5, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    .line 757
    iget-object p5, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {p5, p3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/billingclient/api/SkuDetails;

    .line 758
    iget-object p5, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    if-eqz p5, :cond_1

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p5

    if-lez p5, :cond_1

    .line 759
    iget-object p5, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p5

    :cond_0
    :goto_0
    invoke-interface {p5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    if-eqz v0, :cond_0

    .line 760
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 761
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    .line 762
    invoke-virtual/range {v0 .. v5}, LExtensions/IABillingManager;->initiateUpDowngradeFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/android/billingclient/api/SkuDetails;I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public initiateUpDowngradeFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/android/billingclient/api/SkuDetails;I)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10,
            0x10,
            0x10,
            0x10,
            0x10
        }
        names = {
            "activity",
            "oldSku",
            "purchaseToken",
            "details",
            "proration"
        }
    .end annotation

    .line 780
    invoke-virtual {p0}, LExtensions/IABillingManager;->areSubscriptionsSupported()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 781
    new-instance p2, LExtensions/IABillingManager$15;

    move-object v0, p2

    move-object v1, p0

    move-object v2, p3

    move v3, p5

    move-object v4, p4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LExtensions/IABillingManager$15;-><init>(LExtensions/IABillingManager;Ljava/lang/String;ILcom/android/billingclient/api/SkuDetails;Landroid/app/Activity;)V

    .line 797
    invoke-direct {p0, p2}, LExtensions/IABillingManager;->executeServiceRequest(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public initiateUpdatePrice(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x10
        }
        names = {
            "activity",
            "skuId",
            "ID"
        }
    .end annotation

    .line 714
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 715
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 716
    iput p3, p0, LExtensions/IABillingManager;->lastID:I

    const-string v0, "subs"

    .line 717
    iput-object v0, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    .line 718
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/billingclient/api/SkuDetails;

    .line 719
    invoke-static {}, Lcom/android/billingclient/api/PriceChangeFlowParams;->newBuilder()Lcom/android/billingclient/api/PriceChangeFlowParams$Builder;

    move-result-object v0

    .line 720
    invoke-virtual {v0, p2}, Lcom/android/billingclient/api/PriceChangeFlowParams$Builder;->setSkuDetails(Lcom/android/billingclient/api/SkuDetails;)Lcom/android/billingclient/api/PriceChangeFlowParams$Builder;

    move-result-object p2

    .line 721
    invoke-virtual {p2}, Lcom/android/billingclient/api/PriceChangeFlowParams$Builder;->build()Lcom/android/billingclient/api/PriceChangeFlowParams;

    move-result-object p2

    .line 723
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, LExtensions/IABillingManager$14;

    invoke-direct {v1, p0, p3}, LExtensions/IABillingManager$14;-><init>(LExtensions/IABillingManager;I)V

    invoke-virtual {v0, p1, p2, v1}, Lcom/android/billingclient/api/BillingClient;->launchPriceChangeConfirmationFlow(Landroid/app/Activity;Lcom/android/billingclient/api/PriceChangeFlowParams;Lcom/android/billingclient/api/PriceChangeConfirmationListener;)V

    :cond_0
    return-void
.end method

.method public isBusy()Z
    .locals 1

    .line 160
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    iget-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPeriodEnding(Ljava/lang/String;J)Z
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sku",
            "days"
        }
    .end annotation

    .line 1077
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1078
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/IABillingManager$Subscription;

    .line 1079
    iget-object v2, v1, LExtensions/IABillingManager$Subscription;->ProductId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1081
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 1082
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x18

    mul-long v4, v4, p2

    const-wide/16 v6, 0x3c

    mul-long v4, v4, v6

    mul-long v4, v4, v6

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    add-long/2addr v2, v4

    .line 1083
    iget-object v1, v1, LExtensions/IABillingManager$Subscription;->ExpireSubscriptionPeriod:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-gtz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public isPeriodGrace(Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    .line 1060
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1061
    iget-object v0, p0, LExtensions/IABillingManager;->mSubscriptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LExtensions/IABillingManager$Subscription;

    .line 1062
    iget-object v2, v1, LExtensions/IABillingManager$Subscription;->ProductId:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1064
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 1065
    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    .line 1066
    iget-object v1, v1, LExtensions/IABillingManager$Subscription;->ExpireFreeTrialPeriod:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-lez v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public isReady()Z
    .locals 2

    .line 153
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, LExtensions/IABillingManager;->isStarted:Z

    if-eqz v1, :cond_0

    .line 154
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onPurchasesUpdated(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "billingResult",
            "purchases"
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

    const/4 v0, 0x0

    .line 342
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    const-string v0, "BillingManager"

    const-string v1, "onPurchasesUpdated() - starting check procedures ..."

    .line 343
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    if-nez v1, :cond_0

    .line 345
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 346
    invoke-direct {p0, v1}, LExtensions/IABillingManager;->handleBillingPurchase(Lcom/android/billingclient/api/Purchase;)V

    goto :goto_0

    .line 348
    :cond_0
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const-string v1, "onPurchasesUpdated() - user cancelled the purchase flow - skipping"

    .line 349
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    iget v1, p0, LExtensions/IABillingManager;->lastID:I

    invoke-direct {p0, v0, v1}, LExtensions/IABillingManager;->logErrorType(II)V

    goto :goto_1

    .line 352
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPurchasesUpdated() got unknown resultCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    iget v1, p0, LExtensions/IABillingManager;->lastID:I

    invoke-direct {p0, v0, v1}, LExtensions/IABillingManager;->logErrorType(II)V

    .line 355
    :cond_2
    :goto_1
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingUpdatesListener:LExtensions/IABillingManager$BillingUpdatesListener;

    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    iget-object v1, p0, LExtensions/IABillingManager;->lastType:Ljava/lang/String;

    iget v2, p0, LExtensions/IABillingManager;->lastID:I

    invoke-interface {v0, p2, p1, v1, v2}, LExtensions/IABillingManager$BillingUpdatesListener;->OnPurchaseUpdateFinished(Ljava/util/List;ILjava/lang/String;I)V

    return-void
.end method

.method public queryHistoryPurchases()V
    .locals 2

    .line 589
    iget-object v0, p0, LExtensions/IABillingManager;->mHistoryRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 590
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 591
    new-instance v0, LExtensions/IABillingManager$10;

    invoke-direct {v0, p0}, LExtensions/IABillingManager$10;-><init>(LExtensions/IABillingManager;)V

    const-string v1, "inapp"

    invoke-direct {p0, v1, v0}, LExtensions/IABillingManager;->queryPurchaseHistoryAsync(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public queryPurchaseDetails()V
    .locals 2

    .line 372
    iget-object v0, p0, LExtensions/IABillingManager;->mPurchases:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 373
    iput-boolean v0, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 374
    new-instance v0, LExtensions/IABillingManager$3;

    invoke-direct {v0, p0}, LExtensions/IABillingManager$3;-><init>(LExtensions/IABillingManager;)V

    const-string v1, "subs"

    invoke-direct {p0, v1, v0}, LExtensions/IABillingManager;->queryPurchasesAsync(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public querySkuDetails()V
    .locals 4

    .line 428
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    const/4 v1, 0x1

    const-string v2, "subs"

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 429
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 430
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 431
    iput-boolean v1, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 432
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    .line 433
    invoke-static {}, Lcom/android/billingclient/api/SkuDetailsParams;->newBuilder()Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v1

    .line 434
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setSkusList(Ljava/util/List;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setType(Ljava/lang/String;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    .line 435
    new-instance v0, LExtensions/IABillingManager$5;

    invoke-direct {v0, p0}, LExtensions/IABillingManager$5;-><init>(LExtensions/IABillingManager;)V

    invoke-direct {p0, v1, v2, v0}, LExtensions/IABillingManager;->querySkuDetailsAsync(Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 447
    :cond_0
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 449
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 450
    iput-boolean v1, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 451
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    .line 452
    invoke-static {}, Lcom/android/billingclient/api/SkuDetailsParams;->newBuilder()Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v1

    .line 453
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setSkusList(Ljava/util/List;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v0

    const-string v2, "inapp"

    invoke-virtual {v0, v2}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setType(Ljava/lang/String;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    .line 454
    invoke-direct {p0, v1, v2, v3}, LExtensions/IABillingManager;->querySkuDetailsAsync(Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 456
    :cond_1
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 458
    iget-object v0, p0, LExtensions/IABillingManager;->mSkuDetails:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 459
    iput-boolean v1, p0, LExtensions/IABillingManager;->isDoing:Z

    .line 460
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    .line 461
    invoke-static {}, Lcom/android/billingclient/api/SkuDetailsParams;->newBuilder()Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v1

    .line 462
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setSkusList(Ljava/util/List;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/billingclient/api/SkuDetailsParams$Builder;->setType(Ljava/lang/String;)Lcom/android/billingclient/api/SkuDetailsParams$Builder;

    .line 463
    invoke-direct {p0, v1, v2, v3}, LExtensions/IABillingManager;->querySkuDetailsAsync(Lcom/android/billingclient/api/SkuDetailsParams$Builder;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setListInAppSku(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 195
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    if-nez v0, :cond_1

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    .line 201
    :cond_1
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 202
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    invoke-direct {p0, p1}, LExtensions/IABillingManager;->getListSku(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public setListSku(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "type",
            "sku"
        }
    .end annotation

    if-eqz p2, :cond_4

    .line 174
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "inapp"

    .line 177
    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 178
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    if-nez v0, :cond_1

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    .line 181
    :cond_1
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 182
    sget-object v0, LExtensions/IABillingManager;->IN_APP_SKU:Ljava/util/List;

    invoke-direct {p0, p2}, LExtensions/IABillingManager;->getListSku(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2
    const-string v0, "subs"

    .line 185
    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 186
    sget-object p1, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    if-nez p1, :cond_3

    .line 187
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    sput-object p1, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    .line 189
    :cond_3
    sget-object p1, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 190
    sget-object p1, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    invoke-direct {p0, p2}, LExtensions/IABillingManager;->getListSku(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public setListSubsSku(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "sku"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 206
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    if-nez v0, :cond_1

    .line 210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    .line 212
    :cond_1
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 213
    sget-object v0, LExtensions/IABillingManager;->SUBSCRIPTIONS_SKU:Ljava/util/List;

    invoke-direct {p0, p1}, LExtensions/IABillingManager;->getListSku(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public setObfuscateAccountId(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "oai"
        }
    .end annotation

    .line 218
    iput-object p1, p0, LExtensions/IABillingManager;->obfuscateAccountId:Ljava/lang/String;

    return-void
.end method

.method public setObfuscateIds(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "oai",
            "opi"
        }
    .end annotation

    .line 228
    iput-object p1, p0, LExtensions/IABillingManager;->obfuscateAccountId:Ljava/lang/String;

    .line 229
    iput-object p2, p0, LExtensions/IABillingManager;->obfuscateProfileId:Ljava/lang/String;

    return-void
.end method

.method public setObfuscateProfileId(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "opi"
        }
    .end annotation

    .line 223
    iput-object p1, p0, LExtensions/IABillingManager;->obfuscateProfileId:Ljava/lang/String;

    return-void
.end method

.method public startServiceConnection(Ljava/lang/Runnable;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "executeOnSuccess"
        }
    .end annotation

    .line 803
    iget-object v0, p0, LExtensions/IABillingManager;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, LExtensions/IABillingManager$16;

    invoke-direct {v1, p0, p1}, LExtensions/IABillingManager$16;-><init>(LExtensions/IABillingManager;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    return-void
.end method
