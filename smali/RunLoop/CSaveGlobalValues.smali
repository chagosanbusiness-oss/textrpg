.class public LRunLoop/CSaveGlobalValues;
.super Ljava/lang/Object;
.source "CSaveGlobalValues.java"


# instance fields
.field flags:I

.field rvNumberOfStrings:I

.field rvNumberOfValues:I

.field strings:[Ljava/lang/String;

.field values:[LExpressions/CValue;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, LRunLoop/CSaveGlobalValues;->values:[LExpressions/CValue;

    .line 30
    iput-object v0, p0, LRunLoop/CSaveGlobalValues;->strings:[Ljava/lang/String;

    return-void
.end method
