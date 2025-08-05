.class public LRunLoop/CBackDrawClsZone;
.super LRunLoop/CBackDraw;
.source "CBackDrawClsZone.java"


# instance fields
.field public color:I

.field public x1:I

.field public x2:I

.field public y1:I

.field public y2:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, LRunLoop/CBackDraw;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(LRunLoop/CRun;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rhPtr"
        }
    .end annotation

    .line 37
    sget-object v0, LOpenGL/GLRenderer;->inst:LOpenGL/GLRenderer;

    iget v1, p0, LRunLoop/CBackDrawClsZone;->x1:I

    iget v2, p0, LRunLoop/CBackDrawClsZone;->y1:I

    iget p1, p0, LRunLoop/CBackDrawClsZone;->x2:I

    sub-int v3, p1, v1

    iget p1, p0, LRunLoop/CBackDrawClsZone;->y2:I

    sub-int v4, p1, v2

    iget v5, p0, LRunLoop/CBackDrawClsZone;->color:I

    invoke-virtual/range {v0 .. v5}, LOpenGL/GLRenderer;->fillZone(IIIII)V

    return-void
.end method
