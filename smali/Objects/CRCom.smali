.class public LObjects/CRCom;
.super Ljava/lang/Object;
.source "CRCom.java"


# instance fields
.field public rcAngle:F

.field public rcAnim:I

.field public rcChanged:Z

.field public rcCheckCollides:Z

.field public rcDir:I

.field public rcFadeIn:I

.field public rcFadeOut:I

.field public rcImage:S

.field public rcMaxSpeed:I

.field public rcMinSpeed:I

.field public rcMovementType:I

.field public rcOldAngle:F

.field public rcOldDir:I

.field public rcOldImage:S

.field public rcOldX:I

.field public rcOldX1:I

.field public rcOldX2:I

.field public rcOldY:I

.field public rcOldY1:I

.field public rcOldY2:I

.field public rcPlayer:I

.field public rcScaleX:F

.field public rcScaleY:F

.field public rcSpeed:I

.field public rcSprite:LSprites/CSprite;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput v0, p0, LObjects/CRCom;->rcPlayer:I

    const/4 v1, 0x0

    .line 34
    iput-object v1, p0, LObjects/CRCom;->rcSprite:LSprites/CSprite;

    .line 35
    iput v0, p0, LObjects/CRCom;->rcAnim:I

    const/4 v1, -0x1

    .line 36
    iput-short v1, p0, LObjects/CRCom;->rcImage:S

    .line 40
    iput v0, p0, LObjects/CRCom;->rcDir:I

    .line 41
    iput v0, p0, LObjects/CRCom;->rcSpeed:I

    .line 42
    iput v0, p0, LObjects/CRCom;->rcMinSpeed:I

    .line 43
    iput v0, p0, LObjects/CRCom;->rcMaxSpeed:I

    .line 44
    iput-boolean v0, p0, LObjects/CRCom;->rcChanged:Z

    .line 45
    iput-boolean v0, p0, LObjects/CRCom;->rcCheckCollides:Z

    .line 49
    iput-short v1, p0, LObjects/CRCom;->rcOldImage:S

    .line 57
    iput v0, p0, LObjects/CRCom;->rcFadeIn:I

    .line 58
    iput v0, p0, LObjects/CRCom;->rcFadeOut:I

    return-void
.end method


# virtual methods
.method public init()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 68
    iput v0, p0, LObjects/CRCom;->rcScaleX:F

    .line 69
    iput v0, p0, LObjects/CRCom;->rcScaleY:F

    const/4 v0, 0x0

    .line 70
    iput v0, p0, LObjects/CRCom;->rcAngle:F

    const/4 v0, -0x1

    .line 71
    iput v0, p0, LObjects/CRCom;->rcMovementType:I

    return-void
.end method

.method public kill(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    return-void
.end method
