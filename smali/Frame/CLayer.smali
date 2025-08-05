.class public LFrame/CLayer;
.super Ljava/lang/Object;
.source "CLayer.java"


# static fields
.field public static final FLOPT_NOSAVEBKD:I = 0x4

.field public static final FLOPT_REDRAW:I = 0x10000

.field public static final FLOPT_TOHIDE:I = 0x20000

.field public static final FLOPT_TOSHOW:I = 0x40000

.field public static final FLOPT_VISIBLE:I = 0x10

.field public static final FLOPT_WRAP_HORZ:I = 0x20

.field public static final FLOPT_WRAP_VERT:I = 0x40

.field public static final FLOPT_XCOEF:I = 0x1

.field public static final FLOPT_YCOEF:I = 0x2


# instance fields
.field public angle:F

.field public backUp_dwOptions:I

.field public backUp_nBkdLOs:I

.field public backUp_nFirstLOIndex:I

.field public backUp_xCoef:F

.field public backUp_yCoef:F

.field public dwOptions:I

.field public dx:I

.field public dy:I

.field public effect:S

.field public effectParam:S

.field public m_loZones:LServices/CArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "LServices/CArrayList<",
            "LServices/CArrayList<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public nBkdLOs:I

.field public nFirstLOIndex:I

.field public nZOrderMax:I

.field public pBkd2:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LRunLoop/CBkd2;",
            ">;"
        }
    .end annotation
.end field

.field public pLadders:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "LServices/CRect;",
            ">;"
        }
    .end annotation
.end field

.field public pName:Ljava/lang/String;

.field public scale:F

.field public scaleX:F

.field public scaleY:F

.field public transform:[F

.field public x:I

.field public xCoef:F

.field public xDest:I

.field public xSpot:I

.field public y:I

.field public yCoef:F

.field public yDest:I

.field public ySpot:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, LFrame/CLayer;->pBkd2:Ljava/util/ArrayList;

    .line 61
    iput-object v0, p0, LFrame/CLayer;->pLadders:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 91
    iput v0, p0, LFrame/CLayer;->angle:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 92
    iput v0, p0, LFrame/CLayer;->scale:F

    .line 93
    iput v0, p0, LFrame/CLayer;->scaleX:F

    .line 94
    iput v0, p0, LFrame/CLayer;->scaleY:F

    const/16 v0, 0x10

    new-array v0, v0, [F

    .line 105
    iput-object v0, p0, LFrame/CLayer;->transform:[F

    return-void
.end method


# virtual methods
.method public calculateTransformation(LApplication/CRunApp;)V
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x10
        }
        names = {
            "app"
        }
    .end annotation

    .line 129
    iget v0, p1, LApplication/CRunApp;->scAngle:F

    iget v1, p0, LFrame/CLayer;->angle:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    .line 131
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 132
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 133
    iget v1, p1, LApplication/CRunApp;->scScaleX:F

    iget v3, p0, LFrame/CLayer;->scaleX:F

    mul-float v1, v1, v3

    .line 134
    iget v3, p1, LApplication/CRunApp;->scScaleY:F

    iget v4, p0, LFrame/CLayer;->scaleY:F

    mul-float v3, v3, v4

    .line 135
    iget v4, p1, LApplication/CRunApp;->scXDest:I

    iget v5, p0, LFrame/CLayer;->xDest:I

    add-int/2addr v4, v5

    iget v5, p0, LFrame/CLayer;->dx:I

    sub-int/2addr v4, v5

    .line 136
    iget v5, p1, LApplication/CRunApp;->scYDest:I

    iget v6, p0, LFrame/CLayer;->yDest:I

    add-int/2addr v5, v6

    iget v6, p0, LFrame/CLayer;->dy:I

    sub-int/2addr v5, v6

    .line 137
    iget v6, p1, LApplication/CRunApp;->scXSpot:I

    iget v7, p0, LFrame/CLayer;->xSpot:I

    add-int/2addr v6, v7

    .line 138
    iget p1, p1, LApplication/CRunApp;->scYSpot:I

    iget v7, p0, LFrame/CLayer;->ySpot:I

    add-int/2addr p1, v7

    .line 140
    iget-object v7, p0, LFrame/CLayer;->transform:[F

    mul-float v8, v1, v2

    const/4 v9, 0x0

    aput v8, v7, v9

    neg-float v8, v3

    mul-float v8, v8, v0

    const/4 v9, 0x1

    .line 141
    aput v8, v7, v9

    const/4 v8, 0x2

    const/4 v9, 0x0

    .line 142
    aput v9, v7, v8

    const/4 v8, 0x3

    .line 143
    aput v9, v7, v8

    mul-float v8, v1, v0

    const/4 v10, 0x4

    .line 145
    aput v8, v7, v10

    mul-float v8, v3, v2

    const/4 v10, 0x5

    .line 146
    aput v8, v7, v10

    const/4 v8, 0x6

    .line 147
    aput v9, v7, v8

    const/4 v8, 0x7

    .line 148
    aput v9, v7, v8

    const/16 v8, 0x8

    .line 150
    aput v9, v7, v8

    const/16 v8, 0x9

    .line 151
    aput v9, v7, v8

    const/16 v8, 0xa

    const/high16 v10, 0x3f800000    # 1.0f

    .line 152
    aput v10, v7, v8

    const/16 v8, 0xb

    .line 153
    aput v9, v7, v8

    int-to-float v4, v4

    int-to-float v6, v6

    mul-float v8, v6, v1

    mul-float v8, v8, v2

    sub-float/2addr v4, v8

    int-to-float p1, p1

    mul-float v1, v1, p1

    mul-float v1, v1, v0

    sub-float/2addr v4, v1

    const/16 v1, 0xc

    .line 155
    aput v4, v7, v1

    int-to-float v1, v5

    mul-float p1, p1, v3

    mul-float p1, p1, v2

    sub-float/2addr v1, p1

    mul-float v6, v6, v3

    mul-float v6, v6, v0

    add-float/2addr v1, v6

    const/16 p1, 0xd

    .line 156
    aput v1, v7, p1

    const/16 p1, 0xe

    .line 157
    aput v9, v7, p1

    const/16 p1, 0xf

    .line 158
    aput v10, v7, p1

    return-void
.end method

.method public load(LServices/CFile;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "file"
        }
    .end annotation

    .line 113
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLayer;->dwOptions:I

    .line 114
    invoke-virtual {p1}, LServices/CFile;->readAFloat()F

    move-result v0

    iput v0, p0, LFrame/CLayer;->xCoef:F

    .line 115
    invoke-virtual {p1}, LServices/CFile;->readAFloat()F

    move-result v0

    iput v0, p0, LFrame/CLayer;->yCoef:F

    .line 116
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLayer;->nBkdLOs:I

    .line 117
    invoke-virtual {p1}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LFrame/CLayer;->nFirstLOIndex:I

    .line 118
    invoke-virtual {p1}, LServices/CFile;->readAString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LFrame/CLayer;->pName:Ljava/lang/String;

    .line 120
    iget p1, p0, LFrame/CLayer;->dwOptions:I

    iput p1, p0, LFrame/CLayer;->backUp_dwOptions:I

    .line 121
    iget p1, p0, LFrame/CLayer;->xCoef:F

    iput p1, p0, LFrame/CLayer;->backUp_xCoef:F

    .line 122
    iget p1, p0, LFrame/CLayer;->yCoef:F

    iput p1, p0, LFrame/CLayer;->backUp_yCoef:F

    .line 123
    iget p1, p0, LFrame/CLayer;->nBkdLOs:I

    iput p1, p0, LFrame/CLayer;->backUp_nBkdLOs:I

    .line 124
    iget p1, p0, LFrame/CLayer;->nFirstLOIndex:I

    iput p1, p0, LFrame/CLayer;->backUp_nFirstLOIndex:I

    .line 125
    iget-object p1, p0, LFrame/CLayer;->transform:[F

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-void
.end method
