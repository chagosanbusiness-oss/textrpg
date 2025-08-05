.class public LParams/PARAM_MULTIPLEVAR;
.super LParams/CParam;
.source "PARAM_MULTIPLEVAR.java"


# instance fields
.field public flagMasks:I

.field public flagValues:I

.field public flags:I

.field public values:[LParams/MultiVar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, LParams/CParam;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluate(LObjects/CObject;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 66
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 70
    :cond_0
    iget v0, p0, LParams/PARAM_MULTIPLEVAR;->flagMasks:I

    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v0, v0, LValues/CRVal;->rvValueFlags:I

    iget v2, p0, LParams/PARAM_MULTIPLEVAR;->flagMasks:I

    and-int/2addr v0, v2

    iget v2, p0, LParams/PARAM_MULTIPLEVAR;->flagValues:I

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    .line 77
    :goto_0
    iget-object v2, p0, LParams/PARAM_MULTIPLEVAR;->values:[LParams/MultiVar;

    array-length v3, v2

    if-ge v0, v3, :cond_5

    .line 78
    aget-object v2, v2, v0

    .line 80
    iget-boolean v3, v2, LParams/MultiVar;->global:Z

    if-eqz v3, :cond_2

    .line 81
    iget-object v3, p1, LObjects/CObject;->hoAdRunHeader:LRunLoop/CRun;

    iget-object v3, v3, LRunLoop/CRun;->rhApp:LApplication/CRunApp;

    iget v4, v2, LParams/MultiVar;->index:I

    invoke-virtual {v3, v4}, LApplication/CRunApp;->getGlobalValueAt(I)LExpressions/CValue;

    move-result-object v3

    goto :goto_1

    .line 84
    :cond_2
    iget v3, v2, LParams/MultiVar;->index:I

    iget-object v4, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v4, LValues/CRVal;->rvNumberOfValues:I

    if-lt v3, v4, :cond_3

    .line 86
    iget-object v3, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v2, LParams/MultiVar;->index:I

    add-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, LValues/CRVal;->extendValues(I)Z

    move-result v3

    if-nez v3, :cond_3

    return v1

    .line 89
    :cond_3
    iget-object v3, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v2, LParams/MultiVar;->index:I

    invoke-virtual {v3, v4}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v3

    .line 91
    :goto_1
    iget-object v4, v2, LParams/MultiVar;->val:LExpressions/CValue;

    iget v2, v2, LParams/MultiVar;->op:I

    int-to-short v2, v2

    invoke-static {v3, v4, v2}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    const/4 p1, 0x1

    return p1
.end method

.method public evaluateNoGlobal(LObjects/CObject;)Z
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "pHo"
        }
    .end annotation

    .line 99
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 103
    :cond_0
    iget v0, p0, LParams/PARAM_MULTIPLEVAR;->flagMasks:I

    if-eqz v0, :cond_1

    .line 104
    iget-object v0, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v0, v0, LValues/CRVal;->rvValueFlags:I

    iget v2, p0, LParams/PARAM_MULTIPLEVAR;->flagMasks:I

    and-int/2addr v0, v2

    iget v2, p0, LParams/PARAM_MULTIPLEVAR;->flagValues:I

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    .line 110
    :goto_0
    iget-object v2, p0, LParams/PARAM_MULTIPLEVAR;->values:[LParams/MultiVar;

    array-length v3, v2

    if-ge v0, v3, :cond_4

    .line 112
    aget-object v2, v2, v0

    .line 114
    iget v3, v2, LParams/MultiVar;->index:I

    iget-object v4, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v4, LValues/CRVal;->rvNumberOfValues:I

    if-lt v3, v4, :cond_2

    .line 116
    iget-object v3, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v2, LParams/MultiVar;->index:I

    add-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, LValues/CRVal;->extendValues(I)Z

    move-result v3

    if-nez v3, :cond_2

    return v1

    .line 119
    :cond_2
    iget-object v3, p1, LObjects/CObject;->rov:LValues/CRVal;

    iget v4, v2, LParams/MultiVar;->index:I

    invoke-virtual {v3, v4}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v3

    .line 120
    iget-object v4, v2, LParams/MultiVar;->val:LExpressions/CValue;

    iget v2, v2, LParams/MultiVar;->op:I

    int-to-short v2, v2

    invoke-static {v3, v4, v2}, LRunLoop/CRun;->compareTo(LExpressions/CValue;LExpressions/CValue;S)Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public load(LApplication/CRunApp;)V
    .locals 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 42
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_MULTIPLEVAR;->flags:I

    .line 43
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_MULTIPLEVAR;->flagMasks:I

    .line 44
    iget-object v0, p1, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->readAInt()I

    move-result v0

    iput v0, p0, LParams/PARAM_MULTIPLEVAR;->flagValues:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_0
    const/4 v4, 0x4

    if-ge v2, v4, :cond_1

    .line 48
    iget v5, p0, LParams/PARAM_MULTIPLEVAR;->flags:I

    and-int/2addr v5, v3

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    shl-int/lit8 v3, v3, 0x4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 52
    :cond_1
    :goto_1
    new-array v3, v2, [LParams/MultiVar;

    iput-object v3, p0, LParams/PARAM_MULTIPLEVAR;->values:[LParams/MultiVar;

    const/4 v3, 0x2

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_4

    .line 57
    new-instance v6, LParams/MultiVar;

    iget v7, p0, LParams/PARAM_MULTIPLEVAR;->flags:I

    and-int v8, v7, v3

    if-eqz v8, :cond_2

    const/4 v8, 0x1

    goto :goto_3

    :cond_2
    const/4 v8, 0x0

    :goto_3
    and-int/2addr v7, v4

    if-eqz v7, :cond_3

    const/4 v7, 0x1

    goto :goto_4

    :cond_3
    const/4 v7, 0x0

    :goto_4
    invoke-direct {v6, p1, v8, v7}, LParams/MultiVar;-><init>(LApplication/CRunApp;ZZ)V

    shl-int/lit8 v3, v3, 0x4

    shl-int/lit8 v4, v4, 0x4

    .line 60
    iget-object v7, p0, LParams/PARAM_MULTIPLEVAR;->values:[LParams/MultiVar;

    aput-object v6, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method
