.class public LEvents/CPosStartLoop;
.super Ljava/lang/Object;
.source "CPosStartLoop.java"


# instance fields
.field public m_expPtr:LParams/CParamExpression;

.field public m_name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;LParams/CParamExpression;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "name",
            "expPtr"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, LEvents/CPosStartLoop;->m_name:Ljava/lang/String;

    .line 38
    iput-object p2, p0, LEvents/CPosStartLoop;->m_expPtr:LParams/CParamExpression;

    return-void
.end method
