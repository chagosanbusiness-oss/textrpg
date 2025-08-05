.class public LExpressions/CNativeExpInstance;
.super Ljava/lang/Object;
.source "CNativeExpInstance.java"


# instance fields
.field ho:LObjects/CExtension;

.field public result:LExpressions/CValue;


# direct methods
.method public constructor <init>(LObjects/CExtension;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "ho"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, LExpressions/CValue;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LExpressions/CValue;-><init>(I)V

    iput-object v0, p0, LExpressions/CNativeExpInstance;->result:LExpressions/CValue;

    .line 28
    iput-object p1, p0, LExpressions/CNativeExpInstance;->ho:LObjects/CExtension;

    return-void
.end method


# virtual methods
.method public getParamFloat()F
    .locals 2

    .line 40
    iget-object v0, p0, LExpressions/CNativeExpInstance;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getDouble()D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getParamInt()I
    .locals 1

    .line 32
    iget-object v0, p0, LExpressions/CNativeExpInstance;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getInt()I

    move-result v0

    return v0
.end method

.method public getParamString()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, LExpressions/CNativeExpInstance;->ho:LObjects/CExtension;

    invoke-virtual {v0}, LObjects/CExtension;->getExpParam()LExpressions/CValue;

    move-result-object v0

    invoke-virtual {v0}, LExpressions/CValue;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public setReturnFloat(F)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 52
    iget-object v0, p0, LExpressions/CNativeExpInstance;->result:LExpressions/CValue;

    float-to-double v1, p1

    invoke-virtual {v0, v1, v2}, LExpressions/CValue;->forceDouble(D)V

    return-void
.end method

.method public setReturnInt(I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 44
    iget-object v0, p0, LExpressions/CNativeExpInstance;->result:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceInt(I)V

    return-void
.end method

.method public setReturnString(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "value"
        }
    .end annotation

    .line 48
    iget-object v0, p0, LExpressions/CNativeExpInstance;->result:LExpressions/CValue;

    invoke-virtual {v0, p1}, LExpressions/CValue;->forceString(Ljava/lang/String;)V

    return-void
.end method
