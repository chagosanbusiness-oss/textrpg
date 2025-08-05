.class public LExtensions/CRunInAppAndroid;
.super LExtensions/CRunExtension;
.source "CRunInAppAndroid.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        LExtensions/CRunInAppAndroid$RandomString;
    }
.end annotation


# static fields
.field public static final ACTCHECKONSUBS:I = 0x13

.field public static final ACTDOACKNOWLEDGE:I = 0xb

.field public static final ACTDOCONSUME:I = 0x4

.field public static final ACTDOONLYINVENTORY:I = 0xd

.field public static final ACTFILLINAPPSKU:I = 0x10

.field public static final ACTFILLSUBSSKU:I = 0x11

.field public static final ACTPURCHASEITEM:I = 0x2

.field public static final ACTQUERYHISTORYPURCHASES:I = 0xc

.field public static final ACTQUERYINVENTORY:I = 0x0

.field public static final ACTQUERYPURCHASE:I = 0x7

.field public static final ACTRESTORESUBS:I = 0x12

.field public static final ACTSAVEINT:I = 0x6

.field public static final ACTSAVESTRING:I = 0x5

.field public static final ACTSETDEVPAYLOAD:I = 0x1

.field public static final ACTSETOBFACCOUNTID:I = 0xe

.field public static final ACTSETOBFPROFILEID:I = 0xf

.field public static final ACTSUBSCHANGEPRICE:I = 0xa

.field public static final ACTSUBSCRIPTIONITEM:I = 0x3

.field public static final ACTSUBSDOWNGRADE:I = 0x9

.field public static final ACTSUBSUPGRADE:I = 0x8

.field public static final AUTO_FLG:I = 0x1

.field public static final CNDISACKNOWLEDGED:I = 0x13

.field public static final CNDISBILLBUSY:I = 0xa

.field public static final CNDISBILLING:I = 0x9

.field public static final CNDISCANCELED:I = 0xe

.field public static final CNDISPURCHASED:I = 0x7

.field public static final CNDISREFUNDED:I = 0xd

.field public static final CNDISSUBSCRIPTION:I = 0x8

.field public static final CNDISSUBSENDING:I = 0x1a

.field public static final CNDISSUBSGRACED:I = 0x19

.field public static final CNDONBACKRESTORE:I = 0x17

.field public static final CNDONERROR:I = 0xb

.field public static final CNDONNOTIFY:I = 0xc

.field public static final CNDONPURCHASEACKNOWLEDGED:I = 0x11

.field public static final CNDONPURCHASECONSUME:I = 0x5

.field public static final CNDONPURCHASEEMPTY:I = 0x18

.field public static final CNDONPURCHASEFAIL:I = 0x2

.field public static final CNDONPURCHASEOK:I = 0x1

.field public static final CNDONPURCHASEUPDATE:I = 0x10

.field public static final CNDONQUERYINVENTORY:I = 0x0

.field public static final CNDONQUERYPURCHASESHISTORY:I = 0x14

.field public static final CNDONSUBSCRIPTIONACKNOWLEDGED:I = 0x12

.field public static final CNDONSUBSCRIPTIONCONSUME:I = 0x6

.field public static final CNDONSUBSCRIPTIONFAIL:I = 0x4

.field public static final CNDONSUBSCRIPTIONOK:I = 0x3

.field public static final CNDONSUBSCRIPTIONPRICEFAILED:I = 0x16

.field public static final CNDONSUBSCRIPTIONPRICEOK:I = 0x15

.field public static final CNDONUPDATE:I = 0xf

.field public static final CND_LAST:I = 0x1b

.field public static final EXPDATAINT:I = 0x7

.field public static final EXPDATASTRING:I = 0x6

.field public static final EXPDETAILSAMOUNT:I = 0x14

.field public static final EXPDETAILSCURRENCY:I = 0x15

.field public static final EXPDETAILSDESCRIPTION:I = 0xc

.field public static final EXPDETAILSID:I = 0x8

.field public static final EXPDETAILSJSON:I = 0x1d

.field public static final EXPDETAILSPRICE:I = 0xa

.field public static final EXPDETAILSTITLE:I = 0xb

.field public static final EXPDETAILSTYPE:I = 0x9

.field public static final EXPDEVPAYLOAD:I = 0x12

.field public static final EXPERROR:I = 0x0

.field public static final EXPGETFREETRIALPERIOD:I = 0x18

.field public static final EXPGETINTRODUCTORYPRICE:I = 0x19

.field public static final EXPGETINTRODUCTORYPRICEAMOUNT:I = 0x1a

.field public static final EXPGETINTRODUCTORYPRICECYCLES:I = 0x1c

.field public static final EXPGETINTRODUCTORYPRICEPERIOD:I = 0x1b

.field public static final EXPGETSUBSCRIPTIONPERIOD:I = 0x17

.field public static final EXPGETTOKEN:I = 0x16

.field public static final EXPHISTORYDEVPAYLOAD:I = 0x24

.field public static final EXPHISTORYJSON:I = 0x25

.field public static final EXPHISTORYQTY:I = 0x1f

.field public static final EXPHISTORYSIGNATURE:I = 0x23

.field public static final EXPHISTORYSKU:I = 0x20

.field public static final EXPHISTORYTIME:I = 0x22

.field public static final EXPHISTORYTOKEN:I = 0x21

.field public static final EXPINVENTORY:I = 0x4

.field public static final EXPPURACKNOW:I = 0x28

.field public static final EXPPURAUTORENEW:I = 0x1e

.field public static final EXPPURCHASE:I = 0x5

.field public static final EXPPUROBFACCOUNTID:I = 0x26

.field public static final EXPPUROBFPROFILEID:I = 0x27

.field public static final EXPPURORDERID:I = 0xd

.field public static final EXPPURPACKAGE:I = 0xe

.field public static final EXPPURPRODUCTID:I = 0xf

.field public static final EXPPURSTATE:I = 0x11

.field public static final EXPPURTIME:I = 0x10

.field public static final EXPPURTOKEN:I = 0x13

.field public static final EXPRESPONSE:I = 0x2

.field public static final EXPSTRINGERROR:I = 0x1

.field public static final EXPSTRINGRESPONSE:I = 0x3

.field public static final GETIDXFROMSKU:I = 0x29

.field public static final GETTIMESTRLONG:I = 0x2a

.field public static final REQUEST_RESTORE:I = 0x34014447

.field public static final SUBEXPTIMEFREETRIALPERIOD:I = 0x2c

.field public static final SUBEXPTIMEREGPERIOD:I = 0x2b

.field private static iabilling:LExtensions/IABillingManager;


# instance fields
.field private CanSubscription:Z

.field private DevPayLoad:Ljava/lang/String;

.field private Error:I

.field private InAppSetUp:Z

.field private InRestore:Z

.field private InventoryQty:I

.field private IsBillingBusy:Z

.field private IsBillingOk:Z

.field private IsRefunded:Z

.field private LastResult:I

.field private PurchaseQty:I

.field private Skus_inapp:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Skus_subs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private appEndOn:Z

.field private auto_flag:Z

.field private expRet:LExpressions/CValue;

.field private mSkuAction:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mUpdateListener:LExtensions/IABillingManager$BillingUpdatesListener;

.field private spe:Landroid/content/SharedPreferences$Editor;

.field private strError:Ljava/lang/String;

.field private strLastResult:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 423
    invoke-direct {p0}, LExtensions/CRunExtension;-><init>()V

    .line 160
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, LExtensions/CRunInAppAndroid;->mSkuAction:Ljava/util/LinkedHashMap;

    const/4 v0, 0x0

    .line 162
    iput v0, p0, LExtensions/CRunInAppAndroid;->InventoryQty:I

    .line 163
    iput v0, p0, LExtensions/CRunInAppAndroid;->PurchaseQty:I

    const-string v1, ""

    .line 166
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->DevPayLoad:Ljava/lang/String;

    .line 168
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingOk:Z

    .line 169
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 170
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsRefunded:Z

    .line 172
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->CanSubscription:Z

    .line 173
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    .line 174
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->InRestore:Z

    .line 176
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->appEndOn:Z

    .line 179
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 181
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->strLastResult:Ljava/lang/String;

    const/4 v1, 0x0

    .line 183
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->spe:Landroid/content/SharedPreferences$Editor;

    .line 196
    new-instance v1, LExtensions/CRunInAppAndroid$1;

    invoke-direct {v1, p0}, LExtensions/CRunInAppAndroid$1;-><init>(LExtensions/CRunInAppAndroid;)V

    iput-object v1, p0, LExtensions/CRunInAppAndroid;->mUpdateListener:LExtensions/IABillingManager$BillingUpdatesListener;

    .line 424
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1, v0}, LExpressions/CValue;-><init>(I)V

    iput-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-void
.end method

.method private AcknowledgeSku(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Sku",
            "iD"
        }
    .end annotation

    .line 1047
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_2

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 1048
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1049
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1050
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    const/16 v2, 0xb

    if-nez v0, :cond_1

    .line 1051
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->getPurchaseDetailsList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1053
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1054
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1, p2}, LExtensions/IABillingManager;->initiateAcknowledgeFlow(Ljava/lang/String;I)V

    goto :goto_0

    .line 1056
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xd

    .line 1057
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "13:There is no purchase to acknowledge ..."

    .line 1058
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1059
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 1063
    :cond_1
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 1064
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another operation is in progress."

    .line 1065
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1066
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method private ConsumeSku(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "Sku",
            "iD"
        }
    .end annotation

    .line 1022
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_2

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 1023
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1024
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1025
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    const/16 v2, 0xb

    if-nez v0, :cond_1

    .line 1026
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->getPurchaseDetailsList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1028
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1029
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1, p2}, LExtensions/IABillingManager;->initiateConsumeFlow(Ljava/lang/String;I)V

    goto :goto_0

    .line 1031
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xd

    .line 1032
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "13:Inventory does not exist ..."

    .line 1033
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1034
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    goto :goto_0

    .line 1038
    :cond_1
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 1039
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another async operation is in progress."

    .line 1040
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1041
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {p1, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_2
    :goto_0
    return-void
.end method

.method private InitiatePriceChange(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "SkuId",
            "ID"
        }
    .end annotation

    .line 1109
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1110
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1111
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1112
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1113
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1114
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->SuspendAutoEnd()V

    .line 1115
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v0, v1, p1, p2}, LExtensions/IABillingManager;->initiateUpdatePrice(Landroid/app/Activity;Ljava/lang/String;I)V

    goto :goto_0

    .line 1117
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 1118
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another async operation is in progress."

    .line 1119
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1120
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private PurchaseSku(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "act",
            "Sku",
            "iD"
        }
    .end annotation

    .line 987
    iget-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz p1, :cond_1

    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 988
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v1, ""

    .line 989
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 990
    invoke-virtual {p1}, LExtensions/IABillingManager;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 991
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 992
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->SuspendAutoEnd()V

    .line 993
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->mSkuAction:Ljava/util/LinkedHashMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v0, p2, p3}, LExtensions/IABillingManager;->initiatePurchaseFlow(Landroid/app/Activity;Ljava/lang/String;I)V

    goto :goto_0

    .line 996
    :cond_0
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 997
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another async operation is in progress."

    .line 998
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 999
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private QueryHistoryPurchases()V
    .locals 3

    .line 1144
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1145
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1146
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1147
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1148
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1149
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->queryHistoryPurchases()V

    goto :goto_0

    .line 1151
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 v0, 0xc

    .line 1152
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v0, "12:Another async operation is in progress."

    .line 1153
    iput-object v0, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1154
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private QueryInventory()V
    .locals 3

    .line 1072
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1073
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1074
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1075
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1077
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1078
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->querySkuDetails()V

    goto :goto_0

    .line 1082
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 v0, 0xc

    .line 1083
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v0, "12:Another async operation is in progress."

    .line 1084
    iput-object v0, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1085
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private QueryPurchases()V
    .locals 3

    .line 1127
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1128
    iput v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v2, ""

    .line 1129
    iput-object v2, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1130
    invoke-virtual {v0}, LExtensions/IABillingManager;->isBusy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 1131
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1132
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0}, LExtensions/IABillingManager;->queryPurchaseDetails()V

    goto :goto_0

    .line 1134
    :cond_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 v0, 0xc

    .line 1135
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v0, "12:Another async operation is in progress."

    .line 1136
    iput-object v0, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1137
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private RestoreAutoEnd()V
    .locals 2

    .line 404
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->appEndOn:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 405
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->appEndOn:Z

    .line 406
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    or-int/lit16 v1, v1, 0x400

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method private SubscriptionSku(Landroid/app/Activity;Ljava/lang/String;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "act",
            "Sku",
            "iD"
        }
    .end annotation

    .line 1005
    iget-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz p1, :cond_1

    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 1006
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v1, ""

    .line 1007
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1008
    invoke-virtual {p1}, LExtensions/IABillingManager;->isBusy()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 1009
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1010
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->SuspendAutoEnd()V

    .line 1011
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {p1, v0, p2, p3}, LExtensions/IABillingManager;->initiatePurchaseFlow(Landroid/app/Activity;Ljava/lang/String;I)V

    goto :goto_0

    .line 1013
    :cond_0
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 1014
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another async operation is in progress."

    .line 1015
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1016
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method private SuspendAutoEnd()V
    .locals 2

    .line 412
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->appEndOn:Z

    if-nez v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    if-eqz v0, :cond_0

    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v0, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 413
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->appEndOn:Z

    .line 414
    sget-object v0, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v0, v0, LRuntime/MMFRuntime;->app:LApplication/CRunApp;

    iget v1, v0, LApplication/CRunApp;->hdr2Options:I

    and-int/lit16 v1, v1, -0x401

    iput v1, v0, LApplication/CRunApp;->hdr2Options:I

    :cond_0
    return-void
.end method

.method private UpDownGradeSku(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "act",
            "SkuOld",
            "SkuNew",
            "proration",
            "iD"
        }
    .end annotation

    .line 1091
    iget-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz p1, :cond_1

    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 1092
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v1, ""

    .line 1093
    iput-object v1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1094
    invoke-virtual {p1}, LExtensions/IABillingManager;->isBusy()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 1095
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    .line 1096
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->SuspendAutoEnd()V

    .line 1097
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, LExtensions/IABillingManager;->initiateUpDowngradeFlow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_0

    .line 1099
    :cond_0
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    const/16 p1, 0xc

    .line 1100
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "12:Another async operation is in progress."

    .line 1101
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1102
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 p2, 0xb

    invoke-virtual {p1, p2, v0}, LObjects/CExtension;->pushEvent(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic access$002(LExtensions/CRunInAppAndroid;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    return p1
.end method

.method static synthetic access$100(LExtensions/CRunInAppAndroid;)I
    .locals 0

    .line 55
    iget p0, p0, LExtensions/CRunInAppAndroid;->InventoryQty:I

    return p0
.end method

.method static synthetic access$1000(LExtensions/CRunInAppAndroid;)V
    .locals 0

    .line 55
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->RestoreAutoEnd()V

    return-void
.end method

.method static synthetic access$102(LExtensions/CRunInAppAndroid;I)I
    .locals 0

    .line 55
    iput p1, p0, LExtensions/CRunInAppAndroid;->InventoryQty:I

    return p1
.end method

.method static synthetic access$202(LExtensions/CRunInAppAndroid;I)I
    .locals 0

    .line 55
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    return p1
.end method

.method static synthetic access$302(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 55
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$402(LExtensions/CRunInAppAndroid;I)I
    .locals 0

    .line 55
    iput p1, p0, LExtensions/CRunInAppAndroid;->LastResult:I

    return p1
.end method

.method static synthetic access$500()LExtensions/IABillingManager;
    .locals 1

    .line 55
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    return-object v0
.end method

.method static synthetic access$600(LExtensions/CRunInAppAndroid;)I
    .locals 0

    .line 55
    iget p0, p0, LExtensions/CRunInAppAndroid;->PurchaseQty:I

    return p0
.end method

.method static synthetic access$602(LExtensions/CRunInAppAndroid;I)I
    .locals 0

    .line 55
    iput p1, p0, LExtensions/CRunInAppAndroid;->PurchaseQty:I

    return p1
.end method

.method static synthetic access$702(LExtensions/CRunInAppAndroid;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->IsBillingBusy:Z

    return p1
.end method

.method static synthetic access$800(LExtensions/CRunInAppAndroid;)Ljava/util/LinkedHashMap;
    .locals 0

    .line 55
    iget-object p0, p0, LExtensions/CRunInAppAndroid;->mSkuAction:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static synthetic access$902(LExtensions/CRunInAppAndroid;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 55
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strLastResult:Ljava/lang/String;

    return-object p1
.end method

.method private actCheckSubscriptions(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1352
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LExtensions/IABillingManager;->areSubscriptionsSupported()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1353
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {p1}, LExtensions/IABillingManager;->checkSubscriptions()V

    :cond_0
    return-void
.end method

.method private actDoAcknowledge(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1274
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1275
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1277
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1278
    invoke-direct {p0, v0, p1}, LExtensions/CRunInAppAndroid;->AcknowledgeSku(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0xe

    .line 1280
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "14:No Sku to acknowledge"

    .line 1281
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1282
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    return-void
.end method

.method private actDoConsume(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1198
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1199
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1201
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1202
    invoke-direct {p0, v0, p1}, LExtensions/CRunInAppAndroid;->ConsumeSku(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0xe

    .line 1204
    iput p1, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string p1, "14:No Sku to consume"

    .line 1205
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1206
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v0, 0xb

    invoke-virtual {p1, v0, v1}, LObjects/CExtension;->pushEvent(II)V

    :goto_0
    return-void
.end method

.method private actPurchaseItem(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1182
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1183
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1184
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1185
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p0, v1, v0, p1}, LExtensions/CRunInAppAndroid;->PurchaseSku(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private actQueryHistoryPurchases(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1287
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->QueryHistoryPurchases()V

    return-void
.end method

.method private actQueryInventory(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1164
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1165
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    .line 1167
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1169
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->setListInAppSku(Ljava/lang/String;)V

    .line 1171
    :cond_0
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->QueryInventory()V

    :cond_1
    return-void
.end method

.method private actQueryOnlyInventory(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1291
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->QueryInventory()V

    return-void
.end method

.method private actQueryPurchase(LActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1234
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->QueryPurchases()V

    return-void
.end method

.method private actRestoreSubscription(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1335
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1336
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    .line 1340
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->getIndexfromIDs(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const/4 p1, 0x1

    .line 1342
    sget-object v1, LRuntime/MMFRuntime;->packageName:Ljava/lang/String;

    aput-object v1, v0, p1

    const-string p1, "https://play.google.com/store/account/subscriptions?sku=%s&package=%s"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "https://play.google.com/store/account/subscriptions"

    .line 1345
    :goto_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1346
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1347
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->SuspendAutoEnd()V

    .line 1348
    sget-object p1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const v1, 0x34014447

    invoke-virtual {p1, v0, v1}, LRuntime/MMFRuntime;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    return-void
.end method

.method private actSaveInt(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1223
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1224
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1226
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1227
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, v1}, LRuntime/MMFRuntime;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iput-object v1, p0, LExtensions/CRunInAppAndroid;->spe:Landroid/content/SharedPreferences$Editor;

    .line 1228
    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1229
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->spe:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private actSaveString(LActions/CActExtension;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1212
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1213
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1215
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1216
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, v1}, LRuntime/MMFRuntime;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iput-object v1, p0, LExtensions/CRunInAppAndroid;->spe:Landroid/content/SharedPreferences$Editor;

    .line 1217
    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1218
    iget-object p1, p0, LExtensions/CRunInAppAndroid;->spe:Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private actSetDevPayload(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1176
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1177
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1178
    iput-object p1, p0, LExtensions/CRunInAppAndroid;->DevPayLoad:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method private actSetInAppsSkus(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1321
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1322
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1323
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->setListInAppSku(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private actSetObfuscateAccountId(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1295
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1296
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x40

    if-le v0, v2, :cond_0

    const/4 p1, 0x0

    const/16 v0, -0x3e8

    .line 1298
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v0, " String must be less than 64 chars."

    .line 1299
    iput-object v0, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1300
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 1302
    :cond_0
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    .line 1303
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->setObfuscateAccountId(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private actSetObfuscateProfileId(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1308
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1309
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x40

    if-le v0, v2, :cond_0

    const/4 p1, 0x0

    const/16 v0, -0x3e8

    .line 1311
    iput v0, p0, LExtensions/CRunInAppAndroid;->Error:I

    const-string v0, " String must be less than 64 chars."

    .line 1312
    iput-object v0, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    .line 1313
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0xb

    invoke-virtual {v0, v2, v1}, LObjects/CExtension;->pushEvent(II)V

    .line 1315
    :cond_0
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    .line 1316
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->setObfuscateProfileId(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private actSetSubsSkus(LActions/CActExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1328
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 1329
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 1330
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->setListSubsSku(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private actSubsChangePrice(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1266
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1267
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1268
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 1270
    :cond_0
    invoke-direct {p0, v0, p1}, LExtensions/CRunInAppAndroid;->InitiatePriceChange(Ljava/lang/String;I)V

    return-void
.end method

.method private actSubsDowngrade(LActions/CActExtension;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1252
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v4

    .line 1253
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v5

    .line 1254
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1255
    iget-object v3, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v6, 0x3

    invoke-virtual {p1, v3, v6}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v7

    .line 1256
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    if-le v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    if-gez v2, :cond_2

    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    move v6, v2

    .line 1262
    :goto_1
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, LExtensions/CRunInAppAndroid;->UpDownGradeSku(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)V

    :cond_3
    :goto_2
    return-void
.end method

.method private actSubsUpgrade(LActions/CActExtension;)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1238
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v4

    .line 1239
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v5

    .line 1240
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x2

    invoke-virtual {p1, v0, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v0

    .line 1241
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x3

    invoke-virtual {p1, v2, v3}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result v7

    .line 1242
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    if-le v0, v3, :cond_1

    const/4 v0, 0x3

    :cond_1
    if-gez v0, :cond_2

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    move v6, v0

    .line 1248
    :goto_0
    sget-object v3, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, LExtensions/CRunInAppAndroid;->UpDownGradeSku(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;II)V

    :cond_3
    :goto_1
    return-void
.end method

.method private actSubscriptionItem(LActions/CActExtension;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "act"
        }
    .end annotation

    .line 1190
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LActions/CActExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 1191
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, LActions/CActExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 1192
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1193
    sget-object v1, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-direct {p0, v1, v0, p1}, LExtensions/CRunInAppAndroid;->SubscriptionSku(Landroid/app/Activity;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method private cndIsAcknowledged(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 920
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 921
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 923
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->hasAcknowledged(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndIsBillBusy(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 856
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_0

    .line 857
    invoke-virtual {p1}, LExtensions/IABillingManager;->isBusy()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndIsBilling(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 848
    iget-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz p1, :cond_0

    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_0

    .line 849
    invoke-virtual {p1}, LExtensions/IABillingManager;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private cndIsCanceled(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 882
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 883
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 885
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->hasCanceled(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndIsPurchased(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 824
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 825
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 827
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->hasPurchased(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndIsRefunded(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 872
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 873
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 875
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->hasRefunded(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndIsSubsEnding(LConditions/CCndExtension;)Z
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 974
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object v0

    .line 975
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 976
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    int-to-long v4, p1

    .line 978
    invoke-virtual {v2, v0, v4, v5}, LExtensions/IABillingManager;->isPeriodEnding(Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_0

    return v3

    :cond_0
    return v1
.end method

.method private cndIsSubsInGrace(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 964
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 965
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 967
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->isPeriodGrace(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndIsSubscription(LConditions/CCndExtension;)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 836
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpString(LRunLoop/CRun;I)Ljava/lang/String;

    move-result-object p1

    .line 837
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 839
    invoke-virtual {v0, p1}, LExtensions/IABillingManager;->hasPurchased(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnBackFromRestore(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnError(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnNotify(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnPurchaseAcknowledged(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 900
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 901
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 902
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnPurchaseConsume(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 802
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 803
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 804
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnPurchaseEmpty(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnPurchaseFail(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 769
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 770
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 771
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnPurchaseOk(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 759
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 760
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 761
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnPurchaseUpdate(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnQueryInventory(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnQueryPurchasesHistory(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private cndOnSubsPriceChangeAccepted(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 934
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 935
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 936
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnSubsPriceChangeFailed(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 945
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 946
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 947
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnSubscriptionAcknowledged(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 910
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 911
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 912
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnSubscriptionConsume(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 813
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 814
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 815
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnSubscriptionFail(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 791
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 792
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 793
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnSubscriptionOk(LConditions/CCndExtension;)Z
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    .line 780
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->rh:LRunLoop/CRun;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, LConditions/CCndExtension;->getParamExpression(LRunLoop/CRun;I)I

    move-result p1

    .line 781
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getEventParam()I

    move-result v0

    .line 782
    iget-boolean v2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v2, :cond_0

    sget-object v2, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v2, :cond_0

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private cndOnUpdate(LConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "cnd"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method private expDataInt()LExpressions/CValue;
    .locals 4

    .line 1409
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1410
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1411
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1412
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    invoke-virtual {v2, v1}, LRuntime/MMFRuntime;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1413
    iget-object v3, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v3, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1415
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDataString()LExpressions/CValue;
    .locals 4

    .line 1398
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1399
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1400
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 1401
    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, LRuntime/MMFRuntime;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1402
    iget-object v3, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1404
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsAmount()LExpressions/CValue;
    .locals 4

    .line 1568
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1569
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1570
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1572
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1574
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getPriceAmountMicros()J

    move-result-wide v2

    long-to-int v0, v2

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1576
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsCurrency()LExpressions/CValue;
    .locals 3

    .line 1580
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1581
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1582
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1584
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1585
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getPriceCurrencyCode()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1586
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getPriceCurrencyCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1588
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsDescription()LExpressions/CValue;
    .locals 2

    .line 1472
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1473
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1474
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1476
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1477
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getDescription()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1478
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getDescription()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1480
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsId()LExpressions/CValue;
    .locals 2

    .line 1420
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1421
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1422
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1424
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1425
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getSku()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1426
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getSku()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1428
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsJSON()LExpressions/CValue;
    .locals 3

    .line 1677
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1678
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1679
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1681
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1682
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getOriginalJson()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1683
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getOriginalJson()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1685
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsPrice()LExpressions/CValue;
    .locals 2

    .line 1446
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1447
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1448
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1450
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1451
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getPrice()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1452
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getPrice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1454
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsTitle()LExpressions/CValue;
    .locals 2

    .line 1459
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1460
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1461
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1463
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1464
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getTitle()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1465
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1467
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDetailsType()LExpressions/CValue;
    .locals 2

    .line 1433
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v1, ""

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1434
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1435
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1437
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1438
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1439
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1441
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expDevpayLoad()LExpressions/CValue;
    .locals 3

    .line 1544
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1545
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1546
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1548
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1549
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getDeveloperPayload()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1550
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getDeveloperPayload()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1552
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expError()LExpressions/CValue;
    .locals 2

    .line 1362
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunInAppAndroid;->Error:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1363
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetFreeTrialPeriod()LExpressions/CValue;
    .locals 3

    .line 1615
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1616
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1617
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1619
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1620
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getFreeTrialPeriod()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1621
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getFreeTrialPeriod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1623
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIndexFromSku()LExpressions/CValue;
    .locals 3

    .line 1819
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1820
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1821
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1823
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getIndexfromIDs(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1825
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIntroductoryPrice()LExpressions/CValue;
    .locals 3

    .line 1627
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1628
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1629
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1631
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1632
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPrice()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1633
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPrice()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1635
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIntroductoryPriceAmount()LExpressions/CValue;
    .locals 4

    .line 1639
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1640
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1641
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1643
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1645
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPriceAmountMicros()J

    move-result-wide v2

    long-to-int v0, v2

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1647
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIntroductoryPriceCycles()LExpressions/CValue;
    .locals 3

    .line 1664
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1665
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1666
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1668
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1670
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPriceCycles()I

    move-result v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1673
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetIntroductoryPricePeriod()LExpressions/CValue;
    .locals 3

    .line 1651
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1652
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1653
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1655
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1656
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPricePeriod()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1657
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getIntroductoryPricePeriod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1660
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetSubExpireTimeFreeTrialPeriod()LExpressions/CValue;
    .locals 3

    .line 1852
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1853
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1854
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1856
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSubscriptionExpireFreeTrialTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1858
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetSubExpireTimeRegularPeriod()LExpressions/CValue;
    .locals 3

    .line 1842
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1843
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1844
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1846
    iget-object v2, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSubscriptionExpireEndingTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1848
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetSubscriptionPeriod()LExpressions/CValue;
    .locals 3

    .line 1603
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1604
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1605
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1607
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getSkuDetails(I)Lcom/android/billingclient/api/SkuDetails;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1608
    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getSubscriptionPeriod()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1609
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/SkuDetails;->getSubscriptionPeriod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1611
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetTimeStringFromLong()LExpressions/CValue;
    .locals 3

    .line 1829
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    .line 1830
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1831
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 1833
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 1834
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 1835
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy/MM/dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1836
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1838
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expGetToken()LExpressions/CValue;
    .locals 3

    .line 1592
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1593
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    if-lez v0, :cond_0

    const/16 v1, 0x42

    if-ge v0, v1, :cond_0

    .line 1596
    new-instance v1, LExtensions/CRunInAppAndroid$RandomString;

    invoke-direct {v1, p0, v0}, LExtensions/CRunInAppAndroid$RandomString;-><init>(LExtensions/CRunInAppAndroid;I)V

    .line 1597
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v1}, LExtensions/CRunInAppAndroid$RandomString;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1599
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistoryDevPayload()LExpressions/CValue;
    .locals 3

    .line 1756
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1757
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1758
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1760
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1761
    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getDeveloperPayload()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1762
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getDeveloperPayload()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1764
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistoryJSON()LExpressions/CValue;
    .locals 3

    .line 1768
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1769
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1770
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1772
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1773
    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getOriginalJson()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1774
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getOriginalJson()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1776
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistoryQty()LExpressions/CValue;
    .locals 2

    .line 1701
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1702
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v0, :cond_0

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 1703
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, LExtensions/IABillingManager;->getPurchaseHistorySize()I

    move-result v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1704
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistorySignature()LExpressions/CValue;
    .locals 3

    .line 1744
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1745
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1746
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1748
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1749
    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getSignature()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1750
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getSignature()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1752
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistorySku()LExpressions/CValue;
    .locals 3

    .line 1708
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1709
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1710
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1712
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1713
    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getSkus()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1714
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getSkus()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1716
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistoryTime()LExpressions/CValue;
    .locals 4

    .line 1732
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1733
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1734
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1736
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1738
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getPurchaseTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1740
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expHistoryToken()LExpressions/CValue;
    .locals 3

    .line 1720
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1721
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1722
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1724
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseHistoryDetails(I)Lcom/android/billingclient/api/PurchaseHistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1725
    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1726
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/PurchaseHistoryRecord;->getPurchaseToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1728
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expInventory()LExpressions/CValue;
    .locals 2

    .line 1386
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunInAppAndroid;->InventoryQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1387
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurAcknowledged()LExpressions/CValue;
    .locals 3

    .line 1806
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1807
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1808
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1810
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1811
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1812
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1814
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurAutoRenew()LExpressions/CValue;
    .locals 3

    .line 1689
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1690
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1691
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1693
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1694
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->isAutoRenewing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1695
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1697
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurObfuscateAccountId()LExpressions/CValue;
    .locals 3

    .line 1780
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1781
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1782
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1784
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1785
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1786
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedAccountId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1787
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedAccountId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1789
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurObfuscateProfileId()LExpressions/CValue;
    .locals 3

    .line 1793
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1794
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1795
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1797
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1798
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1799
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedProfileId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1800
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getAccountIdentifiers()Lcom/android/billingclient/api/AccountIdentifiers;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/AccountIdentifiers;->getObfuscatedProfileId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1802
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurOrderId()LExpressions/CValue;
    .locals 3

    .line 1484
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1485
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1486
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1488
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1489
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getOrderId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1490
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getOrderId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1492
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurPackage()LExpressions/CValue;
    .locals 3

    .line 1496
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1497
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1498
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1500
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1501
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1502
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1504
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurProductId()LExpressions/CValue;
    .locals 3

    .line 1508
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1509
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1510
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1512
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1513
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1514
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getSkus()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1516
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurState()LExpressions/CValue;
    .locals 3

    .line 1532
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1533
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceInt(I)V

    .line 1534
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1536
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1538
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceInt(I)V

    .line 1540
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurTime()LExpressions/CValue;
    .locals 4

    .line 1520
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1521
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1522
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1524
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1526
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1528
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurToken()LExpressions/CValue;
    .locals 3

    .line 1556
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    .line 1557
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    const-string v2, ""

    invoke-virtual {v1, v2}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1558
    iget-boolean v1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    if-eqz v1, :cond_0

    sget-object v1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v1, :cond_0

    .line 1560
    invoke-virtual {v1, v0}, LExtensions/IABillingManager;->getPurchaseDetails(I)Lcom/android/billingclient/api/Purchase;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1561
    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1562
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1564
    :cond_0
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expPurchase()LExpressions/CValue;
    .locals 2

    .line 1392
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunInAppAndroid;->PurchaseQty:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1393
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expResponse()LExpressions/CValue;
    .locals 2

    .line 1374
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget v1, p0, LExtensions/CRunInAppAndroid;->LastResult:I

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    .line 1375
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expStringError()LExpressions/CValue;
    .locals 2

    .line 1368
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunInAppAndroid;->strError:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1369
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method

.method private expStringResponse()LExpressions/CValue;
    .locals 2

    .line 1380
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    iget-object v1, p0, LExtensions/CRunInAppAndroid;->strLastResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    .line 1381
    iget-object v0, p0, LExtensions/CRunInAppAndroid;->expRet:LExpressions/CValue;

    return-object v0
.end method


# virtual methods
.method public action(ILActions/CActExtension;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "act"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 646
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actCheckSubscriptions(LActions/CActExtension;)V

    goto :goto_0

    .line 643
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actRestoreSubscription(LActions/CActExtension;)V

    goto :goto_0

    .line 640
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSetSubsSkus(LActions/CActExtension;)V

    goto :goto_0

    .line 637
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSetInAppsSkus(LActions/CActExtension;)V

    goto :goto_0

    .line 634
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSetObfuscateProfileId(LActions/CActExtension;)V

    goto :goto_0

    .line 631
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSetObfuscateAccountId(LActions/CActExtension;)V

    goto :goto_0

    .line 628
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actQueryOnlyInventory(LActions/CActExtension;)V

    goto :goto_0

    .line 625
    :pswitch_7
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actQueryHistoryPurchases(LActions/CActExtension;)V

    goto :goto_0

    .line 622
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actDoAcknowledge(LActions/CActExtension;)V

    goto :goto_0

    .line 619
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSubsChangePrice(LActions/CActExtension;)V

    goto :goto_0

    .line 616
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSubsDowngrade(LActions/CActExtension;)V

    goto :goto_0

    .line 613
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSubsUpgrade(LActions/CActExtension;)V

    goto :goto_0

    .line 610
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actQueryPurchase(LActions/CActExtension;)V

    goto :goto_0

    .line 607
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSaveInt(LActions/CActExtension;)V

    goto :goto_0

    .line 604
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSaveString(LActions/CActExtension;)V

    goto :goto_0

    .line 601
    :pswitch_f
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actDoConsume(LActions/CActExtension;)V

    goto :goto_0

    .line 598
    :pswitch_10
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSubscriptionItem(LActions/CActExtension;)V

    goto :goto_0

    .line 595
    :pswitch_11
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actPurchaseItem(LActions/CActExtension;)V

    goto :goto_0

    .line 592
    :pswitch_12
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actSetDevPayload(LActions/CActExtension;)V

    goto :goto_0

    .line 589
    :pswitch_13
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->actQueryInventory(LActions/CActExtension;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public condition(ILConditions/CCndExtension;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "num",
            "cnd"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x1

    return p1

    .line 577
    :pswitch_0
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsSubsEnding(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 575
    :pswitch_1
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsSubsInGrace(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 573
    :pswitch_2
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseEmpty(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 571
    :pswitch_3
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnBackFromRestore(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 569
    :pswitch_4
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubsPriceChangeFailed(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 567
    :pswitch_5
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubsPriceChangeAccepted(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 565
    :pswitch_6
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnQueryPurchasesHistory(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 563
    :pswitch_7
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsAcknowledged(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 561
    :pswitch_8
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubscriptionAcknowledged(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 559
    :pswitch_9
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseAcknowledged(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 557
    :pswitch_a
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseUpdate(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 555
    :pswitch_b
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnUpdate(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 553
    :pswitch_c
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsCanceled(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 551
    :pswitch_d
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsRefunded(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 549
    :pswitch_e
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnNotify(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 547
    :pswitch_f
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnError(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 545
    :pswitch_10
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsBillBusy(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 543
    :pswitch_11
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsBilling(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 541
    :pswitch_12
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsSubscription(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 539
    :pswitch_13
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndIsPurchased(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 537
    :pswitch_14
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubscriptionConsume(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 535
    :pswitch_15
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseConsume(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 533
    :pswitch_16
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubscriptionFail(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 531
    :pswitch_17
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnSubscriptionOk(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 529
    :pswitch_18
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseFail(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 527
    :pswitch_19
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnPurchaseOk(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    .line 525
    :pswitch_1a
    invoke-direct {p0, p2}, LExtensions/CRunInAppAndroid;->cndOnQueryInventory(LConditions/CCndExtension;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public continueRunObject()V
    .locals 3

    .line 501
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->InRestore:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 502
    iput-boolean v0, p0, LExtensions/CRunInAppAndroid;->InRestore:Z

    .line 503
    iget-object v1, p0, LExtensions/CRunInAppAndroid;->ho:LObjects/CExtension;

    const/16 v2, 0x17

    invoke-virtual {v1, v2, v0}, LObjects/CExtension;->pushEvent(II)V

    .line 506
    :cond_0
    iget-boolean v0, p0, LExtensions/CRunInAppAndroid;->auto_flag:Z

    if-eqz v0, :cond_1

    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_1

    .line 507
    invoke-virtual {v0}, LExtensions/IABillingManager;->queryPurchaseDetails()V

    :cond_1
    return-void
.end method

.method public createRunObject(LServices/CBinaryFile;LRunLoop/CCreateObjectInfo;I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "cob",
            "version"
        }
    .end annotation

    .line 434
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 435
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 436
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    .line 437
    invoke-virtual {p1}, LServices/CBinaryFile;->readShort()S

    const/4 p2, 0x0

    .line 438
    iput-boolean p2, p0, LExtensions/CRunInAppAndroid;->auto_flag:Z

    const/4 v0, 0x3

    if-le p3, v0, :cond_1

    .line 440
    invoke-virtual {p1}, LServices/CBinaryFile;->readInt()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, LExtensions/CRunInAppAndroid;->auto_flag:Z

    :cond_1
    const/16 v0, 0x1c2

    .line 442
    invoke-virtual {p1, v0}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "[\\s\\t\\n\\r]"

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-le p3, v5, :cond_2

    .line 448
    invoke-virtual {p1, v0}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 449
    invoke-virtual {p1, v0}, LServices/CBinaryFile;->readString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 450
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunInAppAndroid;->Skus_inapp:Ljava/util/List;

    .line 451
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, LExtensions/CRunInAppAndroid;->Skus_subs:Ljava/util/List;

    goto :goto_1

    :cond_2
    move-object p1, v6

    .line 455
    :goto_1
    iput p2, p0, LExtensions/CRunInAppAndroid;->PurchaseQty:I

    .line 456
    iput p2, p0, LExtensions/CRunInAppAndroid;->InventoryQty:I

    .line 457
    iput p2, p0, LExtensions/CRunInAppAndroid;->LastResult:I

    .line 458
    iput-object v3, p0, LExtensions/CRunInAppAndroid;->strLastResult:Ljava/lang/String;

    .line 459
    iput-boolean p2, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    .line 460
    iput-boolean p2, p0, LExtensions/CRunInAppAndroid;->InRestore:Z

    .line 462
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-nez v0, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 464
    new-instance v0, LExtensions/IABillingManager;

    sget-object v2, LRuntime/MMFRuntime;->inst:LRuntime/MMFRuntime;

    iget-object v3, p0, LExtensions/CRunInAppAndroid;->mUpdateListener:LExtensions/IABillingManager$BillingUpdatesListener;

    invoke-direct {v0, v2, v1, v3}, LExtensions/IABillingManager;-><init>(Landroid/app/Activity;Ljava/lang/String;LExtensions/IABillingManager$BillingUpdatesListener;)V

    sput-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    :cond_3
    if-le p3, v5, :cond_4

    .line 469
    sget-object p3, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p3, :cond_4

    if-eqz v6, :cond_4

    if-eqz p1, :cond_4

    .line 471
    invoke-virtual {p3, v6}, LExtensions/IABillingManager;->setListInAppSku(Ljava/lang/String;)V

    .line 472
    sget-object p3, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    invoke-virtual {p3, p1}, LExtensions/IABillingManager;->setListSubsSku(Ljava/lang/String;)V

    :cond_4
    return p2
.end method

.method public destroyRunObject(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    .line 482
    sget-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz p1, :cond_0

    .line 483
    invoke-virtual {p1}, LExtensions/IABillingManager;->destroy()V

    :cond_0
    const/4 p1, 0x0

    .line 484
    sput-object p1, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    const/4 p1, 0x0

    .line 485
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->InAppSetUp:Z

    return-void
.end method

.method public expression(I)LExpressions/CValue;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "num"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    .line 746
    :pswitch_0
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetSubExpireTimeFreeTrialPeriod()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 744
    :pswitch_1
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetSubExpireTimeRegularPeriod()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 742
    :pswitch_2
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetTimeStringFromLong()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 740
    :pswitch_3
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetIndexFromSku()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 738
    :pswitch_4
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurAcknowledged()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 736
    :pswitch_5
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurObfuscateProfileId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 734
    :pswitch_6
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurObfuscateAccountId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 732
    :pswitch_7
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistoryJSON()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 730
    :pswitch_8
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistoryDevPayload()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 728
    :pswitch_9
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistorySignature()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 726
    :pswitch_a
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistoryTime()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 724
    :pswitch_b
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistoryToken()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 722
    :pswitch_c
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistorySku()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 720
    :pswitch_d
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expHistoryQty()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 718
    :pswitch_e
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurAutoRenew()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 716
    :pswitch_f
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsJSON()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 714
    :pswitch_10
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetIntroductoryPriceCycles()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 712
    :pswitch_11
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetIntroductoryPricePeriod()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 710
    :pswitch_12
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetIntroductoryPriceAmount()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 708
    :pswitch_13
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetIntroductoryPrice()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 706
    :pswitch_14
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetFreeTrialPeriod()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 704
    :pswitch_15
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetSubscriptionPeriod()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 702
    :pswitch_16
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expGetToken()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 700
    :pswitch_17
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsCurrency()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 698
    :pswitch_18
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsAmount()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 696
    :pswitch_19
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurToken()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 694
    :pswitch_1a
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDevpayLoad()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 692
    :pswitch_1b
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurState()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 690
    :pswitch_1c
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurTime()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 688
    :pswitch_1d
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurProductId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 686
    :pswitch_1e
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurPackage()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 684
    :pswitch_1f
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurOrderId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 682
    :pswitch_20
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsDescription()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 680
    :pswitch_21
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsTitle()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 678
    :pswitch_22
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsPrice()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 676
    :pswitch_23
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsType()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 674
    :pswitch_24
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDetailsId()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 672
    :pswitch_25
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDataInt()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 670
    :pswitch_26
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expDataString()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 668
    :pswitch_27
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expPurchase()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 666
    :pswitch_28
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expInventory()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 664
    :pswitch_29
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expStringResponse()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 662
    :pswitch_2a
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expResponse()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 660
    :pswitch_2b
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expStringError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    .line 658
    :pswitch_2c
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->expError()LExpressions/CValue;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getNumberOfConditions()I
    .locals 1

    const/16 v0, 0x1b

    return v0
.end method

.method public handleRunObject()I
    .locals 1

    .line 490
    sget-object v0, LExtensions/CRunInAppAndroid;->iabilling:LExtensions/IABillingManager;

    if-eqz v0, :cond_0

    .line 491
    invoke-virtual {v0}, LExtensions/IABillingManager;->querySkuDetails()V

    :cond_0
    const/4 v0, 0x2

    return v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "requestCode",
            "resultCode",
            "data"
        }
    .end annotation

    const p2, 0x34014447

    if-ne p1, p2, :cond_0

    .line 514
    invoke-direct {p0}, LExtensions/CRunInAppAndroid;->RestoreAutoEnd()V

    const/4 p1, 0x1

    .line 515
    iput-boolean p1, p0, LExtensions/CRunInAppAndroid;->InRestore:Z

    :cond_0
    return-void
.end method

.method public pauseRunObject()V
    .locals 0

    return-void
.end method

.method verifyDeveloperPayload(Lcom/android/billingclient/api/Purchase;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "p"
        }
    .end annotation

    .line 419
    invoke-virtual {p1}, Lcom/android/billingclient/api/Purchase;->getDeveloperPayload()Ljava/lang/String;

    const/4 p1, 0x1

    return p1
.end method
