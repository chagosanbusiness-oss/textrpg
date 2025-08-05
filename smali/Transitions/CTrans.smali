.class public abstract LTransitions/CTrans;
.super Ljava/lang/Object;
.source "CTrans.java"


# static fields
.field public static final BOTTOM_LEFT:I = 0x2

.field public static final BOTTOM_RIGHT:I = 0x3

.field public static final BOTTOM_TOP:I = 0x3

.field public static final CENTER:I = 0x4

.field public static final CENTER_LEFTRIGHT:I = 0x0

.field public static final CENTER_TOPBOTTOM:I = 0x2

.field public static final DIR_HORZ:I = 0x0

.field public static final DIR_VERT:I = 0x1

.field public static final LEFTRIGHT_CENTER:I = 0x1

.field public static final LEFT_RIGHT:I = 0x0

.field public static final RIGHT_LEFT:I = 0x1

.field public static final TOPBOTTOM_CENTER:I = 0x3

.field public static final TOP_BOTTOM:I = 0x2

.field public static final TOP_LEFT:I = 0x0

.field public static final TOP_RIGHT:I = 0x1

.field public static final TRFLAG_FADEIN:I = 0x1

.field public static final TRFLAG_FADEOUT:I = 0x2


# instance fields
.field public dest:Landroid/graphics/Bitmap;

.field public g2Dest:Landroid/graphics/Canvas;

.field public m_currentTime:J

.field public m_duration:I

.field public m_endTime:J

.field public m_initTime:J

.field public m_overflow:Z

.field public m_running:Z

.field public m_starting:Z

.field public p2Dest:Landroid/graphics/Paint;

.field public source1:Landroid/graphics/Bitmap;

.field public source2:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blit(Landroid/graphics/Bitmap;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "source"
        }
    .end annotation

    .line 124
    iget-object v0, p0, LTransitions/CTrans;->g2Dest:Landroid/graphics/Canvas;

    iget-object v1, p0, LTransitions/CTrans;->p2Dest:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public blit(Landroid/graphics/Bitmap;IIIIII)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "source",
            "xDest",
            "yDest",
            "xSrce",
            "ySrce",
            "width",
            "height"
        }
    .end annotation

    move-object v0, p0

    if-lez p6, :cond_0

    if-lez p7, :cond_0

    .line 131
    iget-object v1, v0, LTransitions/CTrans;->g2Dest:Landroid/graphics/Canvas;

    iget-object v2, v0, LTransitions/CTrans;->p2Dest:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move v8, p2

    move v9, p3

    invoke-static/range {v1 .. v9}, LServices/CServices;->drawRegion(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;IIIIII)V

    :cond_0
    return-void
.end method

.method public abstract end()V
.end method

.method public finish()V
    .locals 0

    return-void
.end method

.method public getDeltaTime()I
    .locals 5

    .line 103
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, LTransitions/CTrans;->m_currentTime:J

    .line 104
    iget-wide v2, p0, LTransitions/CTrans;->m_endTime:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 106
    iput-wide v2, p0, LTransitions/CTrans;->m_currentTime:J

    .line 108
    :cond_0
    iget-wide v0, p0, LTransitions/CTrans;->m_currentTime:J

    iget-wide v2, p0, LTransitions/CTrans;->m_initTime:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public getTimePos()I
    .locals 4

    .line 113
    iget-wide v0, p0, LTransitions/CTrans;->m_currentTime:J

    iget-wide v2, p0, LTransitions/CTrans;->m_initTime:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public abstract init(LTransitions/CTransitionData;LServices/CFile;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "file",
            "display",
            "source",
            "dest"
        }
    .end annotation
.end method

.method public isCompleted()Z
    .locals 6

    .line 94
    iget-boolean v0, p0, LTransitions/CTrans;->m_running:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, LTransitions/CTrans;->m_endTime:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public setTimePos(I)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "msTimePos"
        }
    .end annotation

    .line 118
    iget-wide v0, p0, LTransitions/CTrans;->m_currentTime:J

    int-to-long v2, p1

    sub-long/2addr v0, v2

    iput-wide v0, p0, LTransitions/CTrans;->m_initTime:J

    .line 119
    iget p1, p0, LTransitions/CTrans;->m_duration:I

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, LTransitions/CTrans;->m_endTime:J

    return-void
.end method

.method public start(LTransitions/CTransitionData;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "data",
            "display",
            "debut",
            "fin"
        }
    .end annotation

    .line 70
    iput-object p2, p0, LTransitions/CTrans;->dest:Landroid/graphics/Bitmap;

    .line 71
    new-instance p2, Landroid/graphics/Canvas;

    iget-object v0, p0, LTransitions/CTrans;->dest:Landroid/graphics/Bitmap;

    invoke-direct {p2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object p2, p0, LTransitions/CTrans;->g2Dest:Landroid/graphics/Canvas;

    .line 72
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, LTransitions/CTrans;->p2Dest:Landroid/graphics/Paint;

    .line 73
    iput-object p3, p0, LTransitions/CTrans;->source1:Landroid/graphics/Bitmap;

    .line 74
    iput-object p4, p0, LTransitions/CTrans;->source2:Landroid/graphics/Bitmap;

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, LTransitions/CTrans;->m_initTime:J

    .line 77
    iget p1, p1, LTransitions/CTransitionData;->transDuration:I

    iput p1, p0, LTransitions/CTrans;->m_duration:I

    const/4 p2, 0x1

    if-nez p1, :cond_0

    .line 80
    iput p2, p0, LTransitions/CTrans;->m_duration:I

    .line 82
    :cond_0
    iget-wide p3, p0, LTransitions/CTrans;->m_initTime:J

    iput-wide p3, p0, LTransitions/CTrans;->m_currentTime:J

    .line 83
    iget p1, p0, LTransitions/CTrans;->m_duration:I

    int-to-long v0, p1

    add-long/2addr p3, v0

    iput-wide p3, p0, LTransitions/CTrans;->m_endTime:J

    .line 84
    iput-boolean p2, p0, LTransitions/CTrans;->m_running:Z

    .line 85
    iput-boolean p2, p0, LTransitions/CTrans;->m_starting:Z

    return-void
.end method

.method public abstract stepDraw(I)[LServices/CRect;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "flag"
        }
    .end annotation
.end method

.method public stretch(Landroid/graphics/Bitmap;IIIIIIII)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "source",
            "xDest",
            "yDest",
            "wDest",
            "hDest",
            "xSrce",
            "ySrce",
            "wSrce",
            "hSrce"
        }
    .end annotation

    move-object v0, p0

    if-lez p4, :cond_0

    if-lez p5, :cond_0

    if-lez p8, :cond_0

    if-lez p9, :cond_0

    .line 139
    iget-object v1, v0, LTransitions/CTrans;->g2Dest:Landroid/graphics/Canvas;

    iget-object v2, v0, LTransitions/CTrans;->p2Dest:Landroid/graphics/Paint;

    move-object v3, p1

    move/from16 v4, p6

    move/from16 v5, p7

    move v6, p4

    move v7, p5

    move v8, p2

    move v9, p3

    invoke-static/range {v1 .. v9}, LServices/CServices;->drawRegion(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Bitmap;IIIIII)V

    :cond_0
    return-void
.end method
