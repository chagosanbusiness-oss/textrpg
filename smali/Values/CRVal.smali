.class public LValues/CRVal;
.super Ljava/lang/Object;
.source "CRVal.java"


# static fields
.field public static final STRINGS_NUMBEROF_ALTERABLE_DEFAULT:I = 0xa

.field public static final VALUES_NUMBEROF_ALTERABLE_DEFAULT:I = 0x1a


# instance fields
.field public rvNumberOfStrings:I

.field public rvNumberOfValues:I

.field public rvStrings:[Ljava/lang/String;

.field public rvValueFlags:I

.field public rvValues:[LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public extendStrings(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newNumber"
        }
    .end annotation

    .line 141
    iget v0, p0, LValues/CRVal;->rvNumberOfStrings:I

    new-array v1, v0, [Ljava/lang/String;

    .line 142
    iget-object v1, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 143
    new-array v1, p1, [Ljava/lang/String;

    iput-object v1, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    .line 144
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    .line 146
    array-length v0, v0

    if-ne p1, v0, :cond_0

    .line 148
    iput p1, p0, LValues/CRVal;->rvNumberOfStrings:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public extendValues(I)Z
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "newNumber"
        }
    .end annotation

    .line 126
    iget v0, p0, LValues/CRVal;->rvNumberOfValues:I

    new-array v1, v0, [LExpressions/CValue;

    .line 127
    iget-object v1, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LExpressions/CValue;

    .line 128
    new-array v1, p1, [LExpressions/CValue;

    iput-object v1, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    .line 129
    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [LExpressions/CValue;

    iput-object v0, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    .line 131
    array-length v0, v0

    if-ne p1, v0, :cond_0

    .line 133
    iput p1, p0, LValues/CRVal;->rvNumberOfValues:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getString(I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    .line 112
    iget-object v0, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    aget-object v1, v0, p1

    if-nez v1, :cond_0

    const-string v1, ""

    .line 115
    aput-object v1, v0, p1

    .line 117
    :cond_0
    aget-object p1, v0, p1

    return-object p1
.end method

.method public getValue(I)LExpressions/CValue;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "n"
        }
    .end annotation

    .line 104
    iget-object v0, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aget-object v1, v0, p1

    if-nez v1, :cond_0

    .line 106
    new-instance v1, LExpressions/CValue;

    invoke-direct {v1}, LExpressions/CValue;-><init>()V

    aput-object v1, v0, p1

    .line 108
    :cond_0
    iget-object v0, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public init(LObjects/CObject;LOI/CObjectCommon;LRunLoop/CCreateObjectInfo;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "ho",
            "ocPtr",
            "cob"
        }
    .end annotation

    const/16 p1, 0x1a

    .line 49
    iput p1, p0, LValues/CRVal;->rvNumberOfValues:I

    const/16 p1, 0xa

    .line 50
    iput p1, p0, LValues/CRVal;->rvNumberOfStrings:I

    const/4 p1, 0x0

    .line 51
    iput p1, p0, LValues/CRVal;->rvValueFlags:I

    .line 53
    iget-object p3, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    if-eqz p3, :cond_0

    iget-object p3, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    iget-short p3, p3, LValues/CDefValues;->nValues:S

    iget v0, p0, LValues/CRVal;->rvNumberOfValues:I

    if-le p3, v0, :cond_0

    .line 54
    iget-object p3, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    iget-short p3, p3, LValues/CDefValues;->nValues:S

    iput p3, p0, LValues/CRVal;->rvNumberOfValues:I

    .line 55
    :cond_0
    iget p3, p0, LValues/CRVal;->rvNumberOfValues:I

    new-array p3, p3, [LExpressions/CValue;

    iput-object p3, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    .line 57
    iget-object p3, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    if-eqz p3, :cond_1

    iget-object p3, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    iget-short p3, p3, LValues/CDefStrings;->nStrings:S

    iget v0, p0, LValues/CRVal;->rvNumberOfStrings:I

    if-le p3, v0, :cond_1

    .line 58
    iget-object p3, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    iget-short p3, p3, LValues/CDefStrings;->nStrings:S

    iput p3, p0, LValues/CRVal;->rvNumberOfStrings:I

    .line 59
    :cond_1
    iget p3, p0, LValues/CRVal;->rvNumberOfStrings:I

    new-array p3, p3, [Ljava/lang/String;

    iput-object p3, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    const/4 p3, 0x0

    .line 62
    :goto_0
    iget v0, p0, LValues/CRVal;->rvNumberOfValues:I

    const/4 v1, 0x0

    if-ge p3, v0, :cond_2

    .line 64
    iget-object v0, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aput-object v1, v0, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    .line 66
    :goto_1
    iget v0, p0, LValues/CRVal;->rvNumberOfStrings:I

    if-ge p3, v0, :cond_3

    .line 68
    iget-object v0, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    aput-object v1, v0, p3

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 72
    :cond_3
    iget-object p3, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    if-eqz p3, :cond_5

    const/4 p3, 0x0

    .line 75
    :goto_2
    iget-object v0, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    iget-short v0, v0, LValues/CDefValues;->nValues:S

    if-ge p3, v0, :cond_4

    .line 77
    invoke-virtual {p0, p3}, LValues/CRVal;->getValue(I)LExpressions/CValue;

    move-result-object v0

    .line 78
    iget-object v1, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    iget-object v1, v1, LValues/CDefValues;->values:[I

    aget v1, v1, p3

    invoke-virtual {v0, v1}, LExpressions/CValue;->forceInt(I)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 80
    :cond_4
    iget-object p3, p2, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    iget p3, p3, LValues/CDefValues;->flags:I

    iput p3, p0, LValues/CRVal;->rvValueFlags:I

    .line 82
    :cond_5
    iget-object p3, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    if-eqz p3, :cond_6

    .line 84
    :goto_3
    iget-object p3, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    iget-short p3, p3, LValues/CDefStrings;->nStrings:S

    if-ge p1, p3, :cond_6

    .line 86
    iget-object p3, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    iget-object v0, p2, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    iget-object v0, v0, LValues/CDefStrings;->strings:[Ljava/lang/String;

    aget-object v0, v0, p1

    aput-object v0, p3, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method public kill(Z)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "bFast"
        }
    .end annotation

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 93
    :goto_0
    iget v1, p0, LValues/CRVal;->rvNumberOfValues:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 95
    iget-object v1, p0, LValues/CRVal;->rvValues:[LExpressions/CValue;

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 97
    :cond_0
    :goto_1
    iget v0, p0, LValues/CRVal;->rvNumberOfStrings:I

    if-ge p1, v0, :cond_1

    .line 99
    iget-object v0, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    aput-object v2, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public setString(ILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "n",
            "s"
        }
    .end annotation

    .line 121
    iget-object v0, p0, LValues/CRVal;->rvStrings:[Ljava/lang/String;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    aput-object v1, v0, p1

    return-void
.end method
