.class public LBanks/CEffectParam;
.super Ljava/lang/Object;
.source "CEffectParam.java"


# instance fields
.field public fValue:F

.field public img_handle:S

.field public nValue:I

.field public nValueType:I

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 38
    iput-short v0, p0, LBanks/CEffectParam;->img_handle:S

    return-void
.end method


# virtual methods
.method public destroy(LApplication/CRunApp;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 43
    iget-short v0, p0, LBanks/CEffectParam;->img_handle:S

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 45
    iget-object p1, p1, LApplication/CRunApp;->imageBank:LBanks/CImageBank;

    iget-short v0, p0, LBanks/CEffectParam;->img_handle:S

    invoke-virtual {p1, v0}, LBanks/CImageBank;->getImageFromHandle(S)LBanks/CImage;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 47
    invoke-virtual {p1}, LBanks/CImage;->destroy()V

    :cond_0
    return-void
.end method
