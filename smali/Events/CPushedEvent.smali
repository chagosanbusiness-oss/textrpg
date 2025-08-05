.class public LEvents/CPushedEvent;
.super Ljava/lang/Object;
.source "CPushedEvent.java"


# instance fields
.field public code:I

.field public oi:S

.field public pHo:LObjects/CObject;

.field public param:I

.field public routine:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIILObjects/CObject;S)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "r",
            "c",
            "p",
            "hoPtr",
            "o"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput p1, p0, LEvents/CPushedEvent;->routine:I

    .line 41
    iput p2, p0, LEvents/CPushedEvent;->code:I

    .line 42
    iput p3, p0, LEvents/CPushedEvent;->param:I

    .line 43
    iput-object p4, p0, LEvents/CPushedEvent;->pHo:LObjects/CObject;

    .line 44
    iput-short p5, p0, LEvents/CPushedEvent;->oi:S

    return-void
.end method
