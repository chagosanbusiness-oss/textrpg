.class public LExpressions/CValue;
.super Ljava/lang/Object;
.source "CValue.java"


# static fields
.field public static final TYPE_DOUBLE:B = 0x1t

.field public static final TYPE_INT:B = 0x0t

.field public static final TYPE_STRING:B = 0x2t


# instance fields
.field public doubleValue:D

.field public intValue:I

.field public stringValue:Ljava/lang/String;

.field public type:B


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 40
    iput v0, p0, LExpressions/CValue;->intValue:I

    return-void
.end method

.method public constructor <init>(D)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "d"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 65
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 66
    iput-wide p1, p0, LExpressions/CValue;->doubleValue:D

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "i"
        }
    .end annotation

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 61
    iput p1, p0, LExpressions/CValue;->intValue:I

    return-void
.end method

.method public constructor <init>(LExpressions/CValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object v1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    goto :goto_0

    .line 50
    :cond_1
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 47
    :cond_2
    iget v0, p1, LExpressions/CValue;->intValue:I

    iput v0, p0, LExpressions/CValue;->intValue:I

    .line 56
    :goto_0
    iget-byte p1, p1, LExpressions/CValue;->type:B

    iput-byte p1, p0, LExpressions/CValue;->type:B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "s"
        }
    .end annotation

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 70
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 71
    iput-object p1, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public add(D)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 216
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    add-double/2addr v0, p1

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 219
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 220
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 221
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, p1

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :goto_0
    return-void
.end method

.method public add(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 204
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 210
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 207
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    add-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    :goto_0
    return-void
.end method

.method public add(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 179
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 198
    :cond_0
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    goto :goto_0

    .line 192
    :cond_1
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_2

    .line 193
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v2, p1, LExpressions/CValue;->doubleValue:D

    add-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_2
    if-nez v0, :cond_5

    .line 195
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 182
    :cond_3
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_4

    .line 183
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    add-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_4
    if-ne v0, v1, :cond_5

    .line 186
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 187
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 188
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :cond_5
    :goto_0
    return-void
.end method

.method public andLog(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 414
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 417
    :cond_0
    iget-wide v2, p0, LExpressions/CValue;->doubleValue:D

    double-to-int v0, v2

    iput v0, p0, LExpressions/CValue;->intValue:I

    const/4 v0, 0x0

    .line 418
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 420
    :cond_1
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_2

    .line 421
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    and-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_2
    if-ne v0, v1, :cond_3

    .line 423
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget-wide v1, p1, LExpressions/CValue;->doubleValue:D

    double-to-int p1, v1

    and-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    :cond_3
    :goto_0
    return-void
.end method

.method public convertToDouble()V
    .locals 2

    .line 163
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-nez v0, :cond_0

    .line 165
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v0, v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    const/4 v0, 0x1

    .line 166
    iput-byte v0, p0, LExpressions/CValue;->type:B

    :cond_0
    return-void
.end method

.method public convertToInt()V
    .locals 2

    .line 171
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 173
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    double-to-int v0, v0

    iput v0, p0, LExpressions/CValue;->intValue:I

    const/4 v0, 0x0

    .line 174
    iput-byte v0, p0, LExpressions/CValue;->type:B

    :cond_0
    return-void
.end method

.method public div(LExpressions/CValue;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 312
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 333
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_2

    .line 335
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_1

    .line 336
    iget-wide v2, p0, LExpressions/CValue;->doubleValue:D

    div-double/2addr v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 338
    :cond_1
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_2
    if-nez v0, :cond_8

    .line 342
    iget p1, p1, LExpressions/CValue;->intValue:I

    if-eqz p1, :cond_3

    .line 343
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 345
    :cond_3
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 315
    :cond_4
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_6

    .line 317
    iget p1, p1, LExpressions/CValue;->intValue:I

    if-eqz p1, :cond_5

    .line 318
    iget v0, p0, LExpressions/CValue;->intValue:I

    div-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    .line 320
    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_6
    if-ne v0, v1, :cond_8

    .line 324
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v4, v0

    iput-wide v4, p0, LExpressions/CValue;->doubleValue:D

    .line 325
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 326
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_7

    .line 327
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    iput-wide v4, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 329
    :cond_7
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :cond_8
    :goto_0
    return-void
.end method

.method public equal(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 492
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 496
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpl-double v0, v3, p1

    if-nez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 494
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpl-double v0, v3, p1

    if-nez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public equal(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 482
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 486
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-nez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 484
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-ne v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public equal(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 459
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 474
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_8

    .line 475
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 468
    :cond_1
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_3

    .line 469
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-nez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1

    :cond_3
    if-nez v0, :cond_8

    .line 471
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-nez p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1

    .line 462
    :cond_5
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_7

    .line 463
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-ne v0, p1, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1

    :cond_7
    if-ne v0, v2, :cond_8

    .line 465
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-nez p1, :cond_8

    const/4 v1, 0x1

    :cond_8
    :goto_0
    return v1
.end method

.method public forceDouble(D)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x1

    .line 112
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 113
    iput-wide p1, p0, LExpressions/CValue;->doubleValue:D

    return-void
.end method

.method public forceInt(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 108
    iput p1, p0, LExpressions/CValue;->intValue:I

    return-void
.end method

.method public forceString(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x2

    .line 117
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 118
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    return-void
.end method

.method public forceStringFromDouble(D)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x2

    .line 127
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 128
    invoke-static {p1, p2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    return-void
.end method

.method public forceStringFromInt(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    const/4 v0, 0x2

    .line 122
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 123
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    return-void
.end method

.method public forceValue(LExpressions/CValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 132
    iget-byte v0, p1, LExpressions/CValue;->type:B

    iput-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 142
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    goto :goto_0

    .line 139
    :cond_1
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 136
    :cond_2
    iget p1, p1, LExpressions/CValue;->intValue:I

    iput p1, p0, LExpressions/CValue;->intValue:I

    :goto_0
    return-void
.end method

.method public getDouble()D
    .locals 2

    .line 90
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 95
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    return-wide v0

    .line 93
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public getInt()I
    .locals 2

    .line 79
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 84
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    double-to-int v0, v0

    return v0

    .line 82
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    return v0
.end method

.method public getString()Ljava/lang/String;
    .locals 2

    .line 101
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 102
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getType()B
    .locals 1

    .line 75
    iget-byte v0, p0, LExpressions/CValue;->type:B

    return v0
.end method

.method public greater(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 535
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 539
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpl-double v0, v3, p1

    if-ltz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 537
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpl-double v0, v3, p1

    if-ltz v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public greater(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 525
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 529
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-ltz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 527
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-lt v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public greater(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 502
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 517
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v3, :cond_9

    .line 518
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 511
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_4

    .line 512
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-ltz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-nez v0, :cond_9

    .line 514
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-ltz p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    .line 505
    :cond_6
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_8

    .line 506
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-lt v0, p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    if-ne v0, v2, :cond_9

    .line 508
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-ltz p1, :cond_9

    const/4 v1, 0x1

    :cond_9
    :goto_0
    return v1
.end method

.method public greaterThan(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 621
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 625
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpl-double v0, v3, p1

    if-lez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 623
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpl-double v0, v3, p1

    if-lez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public greaterThan(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 611
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 615
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 613
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-le v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public greaterThan(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 588
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 603
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v3, :cond_9

    .line 604
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 597
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_4

    .line 598
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-lez p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-nez v0, :cond_9

    .line 600
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-lez p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    .line 591
    :cond_6
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_8

    .line 592
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-le v0, p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    if-ne v0, v2, :cond_9

    .line 594
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-lez p1, :cond_9

    const/4 v1, 0x1

    :cond_9
    :goto_0
    return v1
.end method

.method public lower(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 578
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 582
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpg-double v0, v3, p1

    if-gtz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 580
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpg-double v0, v3, p1

    if-gtz v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public lower(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 568
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 572
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpg-double p1, v3, v5

    if-gtz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 570
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-gt v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public lower(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 545
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 560
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v3, :cond_9

    .line 561
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-gtz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 554
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_4

    .line 555
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpg-double p1, v3, v5

    if-gtz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-nez v0, :cond_9

    .line 557
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpg-double p1, v3, v5

    if-gtz p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    .line 548
    :cond_6
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_8

    .line 549
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-gt v0, p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    if-ne v0, v2, :cond_9

    .line 551
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpg-double p1, v3, v5

    if-gtz p1, :cond_9

    const/4 v1, 0x1

    :cond_9
    :goto_0
    return v1
.end method

.method public lowerThan(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 664
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 668
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpg-double v0, v3, p1

    if-gez v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 666
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpg-double v0, v3, p1

    if-gez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public lowerThan(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 654
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 658
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpg-double p1, v3, v5

    if-gez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 656
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-ge v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public lowerThan(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 631
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 646
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v3, :cond_9

    .line 647
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 640
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_4

    .line 641
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpg-double p1, v3, v5

    if-gez p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-nez v0, :cond_9

    .line 643
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpg-double p1, v3, v5

    if-gez p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    .line 634
    :cond_6
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_8

    .line 635
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-ge v0, p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    if-ne v0, v2, :cond_9

    .line 637
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpg-double p1, v3, v5

    if-gez p1, :cond_9

    const/4 v1, 0x1

    :cond_9
    :goto_0
    return v1
.end method

.method public mod(LExpressions/CValue;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 374
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 395
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_2

    .line 397
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_1

    .line 398
    iget-wide v2, p0, LExpressions/CValue;->doubleValue:D

    rem-double/2addr v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 400
    :cond_1
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_2
    if-nez v0, :cond_8

    .line 404
    iget p1, p1, LExpressions/CValue;->intValue:I

    if-eqz p1, :cond_3

    .line 405
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 407
    :cond_3
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 377
    :cond_4
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_6

    .line 379
    iget p1, p1, LExpressions/CValue;->intValue:I

    if-eqz p1, :cond_5

    .line 380
    iget v0, p0, LExpressions/CValue;->intValue:I

    rem-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    .line 382
    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_6
    if-ne v0, v1, :cond_8

    .line 386
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v4, v0

    iput-wide v4, p0, LExpressions/CValue;->doubleValue:D

    .line 387
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 388
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_7

    .line 389
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    rem-double/2addr v4, v0

    iput-wide v4, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 391
    :cond_7
    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :cond_8
    :goto_0
    return-void
.end method

.method public mul(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 290
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_1

    .line 304
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v2, p1, LExpressions/CValue;->doubleValue:D

    mul-double v0, v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_1
    if-nez v0, :cond_4

    .line 306
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 293
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_3

    .line 294
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    mul-int v0, v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_3
    if-ne v0, v1, :cond_4

    .line 297
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 298
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 299
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :cond_4
    :goto_0
    return-void
.end method

.method public negate()V
    .locals 2

    .line 278
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    neg-double v0, v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 281
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    neg-int v0, v0

    iput v0, p0, LExpressions/CValue;->intValue:I

    :goto_0
    return-void
.end method

.method public notEqual(D)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 707
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 711
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    cmpl-double v0, v3, p1

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 709
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    cmpl-double v0, v3, p1

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public notEqual(I)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 697
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_0

    return v1

    .line 701
    :cond_0
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 699
    :cond_2
    iget v0, p0, LExpressions/CValue;->intValue:I

    if-eq v0, p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method public notEqual(LExpressions/CValue;)Z
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 674
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    goto :goto_0

    .line 689
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v3, :cond_9

    .line 690
    iget-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 683
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v2, :cond_4

    .line 684
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-eqz p1, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    if-nez v0, :cond_9

    .line 686
    iget-wide v3, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v5, p1

    cmpl-double p1, v3, v5

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1

    .line 677
    :cond_6
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_8

    .line 678
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    if-eq v0, p1, :cond_7

    const/4 v1, 0x1

    :cond_7
    return v1

    :cond_8
    if-ne v0, v2, :cond_9

    .line 680
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v3, v0

    iget-wide v5, p1, LExpressions/CValue;->doubleValue:D

    cmpl-double p1, v3, v5

    if-eqz p1, :cond_9

    const/4 v1, 0x1

    :cond_9
    :goto_0
    return v1
.end method

.method public orLog(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 429
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 432
    :cond_0
    iget-wide v2, p0, LExpressions/CValue;->doubleValue:D

    double-to-int v0, v2

    iput v0, p0, LExpressions/CValue;->intValue:I

    const/4 v0, 0x0

    .line 433
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 435
    :cond_1
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_2

    .line 436
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    or-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_2
    if-ne v0, v1, :cond_3

    .line 438
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget-wide v1, p1, LExpressions/CValue;->doubleValue:D

    double-to-int p1, v1

    or-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    :cond_3
    :goto_0
    return-void
.end method

.method public pow(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 352
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 365
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_1

    .line 366
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v2, p1, LExpressions/CValue;->doubleValue:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_1
    if-nez v0, :cond_4

    .line 368
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 355
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_3

    .line 356
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v0, v0

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_3
    if-ne v0, v1, :cond_4

    .line 359
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 360
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 361
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    :cond_4
    :goto_0
    return-void
.end method

.method public setValue(LExpressions/CValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 148
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 157
    :cond_0
    new-instance v0, Ljava/lang/String;

    iget-object p1, p1, LExpressions/CValue;->stringValue:Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, LExpressions/CValue;->stringValue:Ljava/lang/String;

    goto :goto_0

    .line 154
    :cond_1
    invoke-virtual {p1}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 151
    :cond_2
    invoke-virtual {p1}, LExpressions/CValue;->getInt()I

    move-result p1

    iput p1, p0, LExpressions/CValue;->intValue:I

    :goto_0
    return-void
.end method

.method public sub(D)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 264
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 272
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    sub-double/2addr v0, p1

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 267
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 268
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 269
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, p1

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :goto_0
    return-void
.end method

.method public sub(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 252
    iget-byte v0, p0, LExpressions/CValue;->type:B

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 258
    :cond_0
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 255
    :cond_1
    iget v0, p0, LExpressions/CValue;->intValue:I

    sub-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    :goto_0
    return-void
.end method

.method public sub(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 230
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 243
    :cond_0
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-ne v0, v1, :cond_1

    .line 244
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget-wide v2, p1, LExpressions/CValue;->doubleValue:D

    sub-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    :cond_1
    if-nez v0, :cond_4

    .line 246
    iget-wide v0, p0, LExpressions/CValue;->doubleValue:D

    iget p1, p1, LExpressions/CValue;->intValue:I

    int-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    iput-wide v0, p0, LExpressions/CValue;->doubleValue:D

    goto :goto_0

    .line 233
    :cond_2
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_3

    .line 234
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    sub-int/2addr v0, p1

    iput v0, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_3
    if-ne v0, v1, :cond_4

    .line 237
    iget v0, p0, LExpressions/CValue;->intValue:I

    int-to-double v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    .line 238
    iput-byte v1, p0, LExpressions/CValue;->type:B

    .line 239
    iget-wide v0, p1, LExpressions/CValue;->doubleValue:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v2, v0

    iput-wide v2, p0, LExpressions/CValue;->doubleValue:D

    :cond_4
    :goto_0
    return-void
.end method

.method public xorLog(LExpressions/CValue;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 444
    iget-byte v0, p0, LExpressions/CValue;->type:B

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 447
    :cond_0
    iget-wide v2, p0, LExpressions/CValue;->doubleValue:D

    double-to-int v0, v2

    iput v0, p0, LExpressions/CValue;->intValue:I

    const/4 v0, 0x0

    .line 448
    iput-byte v0, p0, LExpressions/CValue;->type:B

    .line 450
    :cond_1
    iget-byte v0, p1, LExpressions/CValue;->type:B

    if-nez v0, :cond_2

    .line 451
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget p1, p1, LExpressions/CValue;->intValue:I

    xor-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    goto :goto_0

    :cond_2
    if-ne v0, v1, :cond_3

    .line 453
    iget v0, p0, LExpressions/CValue;->intValue:I

    iget-wide v1, p1, LExpressions/CValue;->doubleValue:D

    double-to-int p1, v1

    xor-int/2addr p1, v0

    iput p1, p0, LExpressions/CValue;->intValue:I

    :cond_3
    :goto_0
    return-void
.end method
