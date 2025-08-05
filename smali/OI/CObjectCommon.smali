.class public LOI/CObjectCommon;
.super LOI/COC;
.source "CObjectCommon.java"


# static fields
.field public static final OCFLAGS2_AUTOMATICROTATION:S = 0x40s

.field public static final OCFLAGS2_COLBOX:S = 0x4s

.field public static final OCFLAGS2_DONTSAVEBKD:S = 0x1s

.field public static final OCFLAGS2_INITFLAGS:S = 0x80s

.field public static final OCFLAGS2_OBSTACLEMASK:S = 0x30s

.field public static final OCFLAGS2_OBSTACLESHIFT:S = 0x4s

.field public static final OCFLAGS2_OBSTACLE_LADDER:S = 0x30s

.field public static final OCFLAGS2_OBSTACLE_PLATFORM:S = 0x20s

.field public static final OCFLAGS2_OBSTACLE_SOLID:S = 0x10s

.field public static final OCFLAGS2_SOLIDBKD:S = 0x2s

.field public static final OCFLAGS2_VISIBLEATSTART:S = 0x8s

.field public static final OEFLAG_ANIMATIONS:I = 0x20

.field public static final OEFLAG_BACKGROUND:I = 0x2

.field public static final OEFLAG_BACKSAVE:I = 0x4

.field public static final OEFLAG_DISPLAYINFRONT:I = 0x1

.field public static final OEFLAG_DONTCREATEATSTART:I = 0x20000

.field public static final OEFLAG_DONTRESETANIMCOUNTER:I = 0x100000

.field public static final OEFLAG_INTERNALBACKSAVE:I = 0x400

.field public static final OEFLAG_MANUALSLEEP:I = 0x8000

.field public static final OEFLAG_MOVEMENTS:I = 0x10

.field public static final OEFLAG_NEVERKILL:I = 0x2000

.field public static final OEFLAG_NEVERSLEEP:I = 0x4000

.field public static final OEFLAG_QUICKDISPLAY:I = 0x1000

.field public static final OEFLAG_RUNBEFOREFADEIN:I = 0x8

.field public static final OEFLAG_SCROLLINGINDEPENDANT:I = 0x800

.field public static final OEFLAG_SPRITES:I = 0x200

.field public static final OEFLAG_TABSTOP:I = 0x40

.field public static final OEFLAG_TEXT:I = 0x10000

.field public static final OEFLAG_VALUES:I = 0x100

.field public static final OEFLAG_WINDOWPROC:I = 0x80

.field public static final OEPREFS_BACKEFFECTS:S = 0x40s

.field public static final OEPREFS_BACKSAVE:S = 0x1s

.field public static final OEPREFS_FINECOLLISIONS:S = 0x400s

.field public static final OEPREFS_GLOBAL:S = 0x20s

.field public static final OEPREFS_INKEFFECTS:S = 0x100s

.field public static final OEPREFS_KILL:S = 0x80s

.field public static final OEPREFS_LOADONCALL:S = 0x10s

.field public static final OEPREFS_QUICKDISPLAY:S = 0x4s

.field public static final OEPREFS_SCROLLINGINDEPENDANT:S = 0x2s

.field public static final OEPREFS_SLEEP:S = 0x8s

.field public static final OEPREFS_TRANSITIONS:S = 0x200s


# instance fields
.field public ocAnimations:LAnimations/CAnimHeader;

.field public ocBackColor:I

.field public ocCounters:LOI/CDefCounters;

.field public ocExtension:[B

.field public ocFadeIn:LTransitions/CTransitionData;

.field public ocFadeOut:LTransitions/CTransitionData;

.field public ocFlags2:S

.field public ocID:I

.field public ocIdentifier:I

.field public ocMovements:LMovements/CMoveDefList;

.field public ocOEFlags:I

.field public ocOEPrefs:S

.field public ocObject:LOI/CDefObject;

.field public ocPrivate:I

.field public ocQualifiers:[S

.field public ocStrings:LValues/CDefStrings;

.field public ocValues:LValues/CDefValues;

.field public ocVersion:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 105
    invoke-direct {p0}, LOI/COC;-><init>()V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, LOI/CObjectCommon;->ocFadeIn:LTransitions/CTransitionData;

    .line 92
    iput-object v0, p0, LOI/CObjectCommon;->ocFadeOut:LTransitions/CTransitionData;

    .line 93
    iput-object v0, p0, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    .line 94
    iput-object v0, p0, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    .line 95
    iput-object v0, p0, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    .line 96
    iput-object v0, p0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    .line 97
    iput-object v0, p0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 98
    iput-object v0, p0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    .line 99
    iput-object v0, p0, LOI/CObjectCommon;->ocExtension:[B

    const/4 v0, 0x0

    .line 100
    iput v0, p0, LOI/CObjectCommon;->ocVersion:I

    .line 101
    iput v0, p0, LOI/CObjectCommon;->ocID:I

    .line 102
    iput v0, p0, LOI/CObjectCommon;->ocPrivate:I

    return-void
.end method


# virtual methods
.method public enumElements(LBanks/IEnum;LBanks/IEnum;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "enumImages",
            "enumFonts"
        }
    .end annotation

    .line 244
    iget-object v0, p0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0, p1}, LAnimations/CAnimHeader;->enumElements(LBanks/IEnum;)V

    .line 248
    :cond_0
    iget-object v0, p0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    if-eqz v0, :cond_1

    .line 250
    invoke-virtual {v0, p1, p2}, LOI/CDefObject;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    .line 252
    :cond_1
    iget-object v0, p0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    if-eqz v0, :cond_2

    .line 254
    invoke-virtual {v0, p1, p2}, LOI/CDefCounters;->enumElements(LBanks/IEnum;LBanks/IEnum;)V

    :cond_2
    return-void
.end method

.method public load(LServices/CFile;SLOI/COI;)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0
        }
        names = {
            "file",
            "type",
            "pOi"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 112
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->getFilePointer()I

    move-result v3

    int-to-long v3, v3

    const/16 v5, 0x8

    new-array v6, v5, [S

    .line 113
    iput-object v6, v0, LOI/CObjectCommon;->ocQualifiers:[S

    const/4 v6, 0x4

    .line 117
    invoke-virtual {v1, v6}, LServices/CFile;->skipBytes(I)I

    .line 118
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v7

    .line 119
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v8

    const/4 v9, 0x2

    .line 120
    invoke-virtual {v1, v9}, LServices/CFile;->skipBytes(I)I

    .line 121
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v10

    .line 122
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v11

    .line 123
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v12

    .line 124
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v13

    iput v13, v0, LOI/CObjectCommon;->ocOEFlags:I

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v5, :cond_0

    .line 126
    iget-object v15, v0, LOI/CObjectCommon;->ocQualifiers:[S

    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v16

    aput-short v16, v15, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v5

    .line 128
    invoke-virtual {v1, v9}, LServices/CFile;->skipBytes(I)I

    .line 129
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v9

    .line 130
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v14

    iput-short v14, v0, LOI/CObjectCommon;->ocFlags2:S

    .line 131
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAShort()S

    move-result v14

    iput-short v14, v0, LOI/CObjectCommon;->ocOEPrefs:S

    .line 132
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v14

    iput v14, v0, LOI/CObjectCommon;->ocIdentifier:I

    .line 133
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAColor()I

    move-result v14

    iput v14, v0, LOI/CObjectCommon;->ocBackColor:I

    .line 134
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v14

    .line 135
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v15

    .line 140
    iget v13, v0, LOI/CObjectCommon;->ocOEFlags:I

    and-int/lit16 v13, v13, -0x1001

    iput v13, v0, LOI/CObjectCommon;->ocOEFlags:I

    if-eqz v7, :cond_1

    int-to-long v6, v7

    add-long/2addr v6, v3

    .line 145
    invoke-virtual {v1, v6, v7}, LServices/CFile;->seek(J)V

    .line 146
    new-instance v6, LMovements/CMoveDefList;

    invoke-direct {v6}, LMovements/CMoveDefList;-><init>()V

    iput-object v6, v0, LOI/CObjectCommon;->ocMovements:LMovements/CMoveDefList;

    .line 147
    invoke-virtual {v6, v1}, LMovements/CMoveDefList;->load(LServices/CFile;)V

    :cond_1
    if-eqz v8, :cond_3

    int-to-long v6, v8

    add-long/2addr v6, v3

    .line 152
    invoke-virtual {v1, v6, v7}, LServices/CFile;->seek(J)V

    .line 153
    new-instance v6, LValues/CDefValues;

    invoke-direct {v6}, LValues/CDefValues;-><init>()V

    iput-object v6, v0, LOI/CObjectCommon;->ocValues:LValues/CDefValues;

    .line 154
    iget-short v7, v0, LOI/CObjectCommon;->ocFlags2:S

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v6, v1, v7}, LValues/CDefValues;->load(LServices/CFile;Z)V

    :cond_3
    if-eqz v9, :cond_4

    int-to-long v6, v9

    add-long/2addr v6, v3

    .line 159
    invoke-virtual {v1, v6, v7}, LServices/CFile;->seek(J)V

    .line 160
    new-instance v6, LValues/CDefStrings;

    invoke-direct {v6}, LValues/CDefStrings;-><init>()V

    iput-object v6, v0, LOI/CObjectCommon;->ocStrings:LValues/CDefStrings;

    .line 161
    invoke-virtual {v6, v1}, LValues/CDefStrings;->load(LServices/CFile;)V

    :cond_4
    if-eqz v5, :cond_5

    int-to-long v5, v5

    add-long/2addr v5, v3

    .line 166
    invoke-virtual {v1, v5, v6}, LServices/CFile;->seek(J)V

    .line 167
    new-instance v5, LAnimations/CAnimHeader;

    invoke-direct {v5}, LAnimations/CAnimHeader;-><init>()V

    iput-object v5, v0, LOI/CObjectCommon;->ocAnimations:LAnimations/CAnimHeader;

    .line 168
    invoke-virtual {v5, v1}, LAnimations/CAnimHeader;->load(LServices/CFile;)V

    :cond_5
    if-eqz v10, :cond_6

    int-to-long v5, v10

    add-long/2addr v5, v3

    .line 173
    invoke-virtual {v1, v5, v6}, LServices/CFile;->seek(J)V

    .line 174
    new-instance v5, LOI/CDefCounter;

    invoke-direct {v5}, LOI/CDefCounter;-><init>()V

    iput-object v5, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    .line 175
    invoke-virtual {v5, v1}, LOI/CDefObject;->load(LServices/CFile;)V

    :cond_6
    if-eqz v12, :cond_7

    int-to-long v5, v12

    add-long/2addr v5, v3

    .line 180
    invoke-virtual {v1, v5, v6}, LServices/CFile;->seek(J)V

    .line 181
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v5

    const/4 v6, 0x4

    .line 182
    invoke-virtual {v1, v6}, LServices/CFile;->skipBytes(I)I

    .line 183
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v6

    iput v6, v0, LOI/CObjectCommon;->ocVersion:I

    .line 184
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v6

    iput v6, v0, LOI/CObjectCommon;->ocID:I

    .line 185
    invoke-virtual/range {p1 .. p1}, LServices/CFile;->readAInt()I

    move-result v6

    iput v6, v0, LOI/CObjectCommon;->ocPrivate:I

    add-int/lit8 v5, v5, -0x14

    if-eqz v5, :cond_7

    .line 189
    new-array v5, v5, [B

    iput-object v5, v0, LOI/CObjectCommon;->ocExtension:[B

    .line 190
    invoke-virtual {v1, v5}, LServices/CFile;->read([B)I

    :cond_7
    if-eqz v14, :cond_8

    int-to-long v5, v14

    add-long/2addr v5, v3

    .line 196
    invoke-virtual {v1, v5, v6}, LServices/CFile;->seek(J)V

    .line 197
    new-instance v5, LTransitions/CTransitionData;

    invoke-direct {v5}, LTransitions/CTransitionData;-><init>()V

    iput-object v5, v0, LOI/CObjectCommon;->ocFadeIn:LTransitions/CTransitionData;

    .line 198
    invoke-virtual {v5, v1}, LTransitions/CTransitionData;->load(LServices/CFile;)V

    :cond_8
    if-eqz v15, :cond_9

    int-to-long v5, v15

    add-long/2addr v5, v3

    .line 203
    invoke-virtual {v1, v5, v6}, LServices/CFile;->seek(J)V

    .line 204
    new-instance v5, LTransitions/CTransitionData;

    invoke-direct {v5}, LTransitions/CTransitionData;-><init>()V

    iput-object v5, v0, LOI/CObjectCommon;->ocFadeOut:LTransitions/CTransitionData;

    .line 205
    invoke-virtual {v5, v1}, LTransitions/CTransitionData;->load(LServices/CFile;)V

    :cond_9
    if-eqz v11, :cond_d

    int-to-long v5, v11

    add-long/2addr v3, v5

    .line 210
    invoke-virtual {v1, v3, v4}, LServices/CFile;->seek(J)V

    const/4 v3, 0x3

    if-eq v2, v3, :cond_c

    const/4 v3, 0x4

    if-eq v2, v3, :cond_c

    const/4 v3, 0x5

    if-eq v2, v3, :cond_b

    const/4 v3, 0x6

    if-eq v2, v3, :cond_b

    const/4 v3, 0x7

    if-eq v2, v3, :cond_b

    const/16 v3, 0x9

    if-eq v2, v3, :cond_a

    goto :goto_2

    .line 235
    :cond_a
    new-instance v2, LOI/CDefCCA;

    invoke-direct {v2}, LOI/CDefCCA;-><init>()V

    iput-object v2, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    .line 236
    invoke-virtual {v2, v1}, LOI/CDefObject;->load(LServices/CFile;)V

    goto :goto_2

    .line 222
    :cond_b
    new-instance v2, LOI/CDefCounters;

    invoke-direct {v2}, LOI/CDefCounters;-><init>()V

    iput-object v2, v0, LOI/CObjectCommon;->ocCounters:LOI/CDefCounters;

    .line 223
    invoke-virtual {v2, v1}, LOI/CDefCounters;->load(LServices/CFile;)V

    goto :goto_2

    .line 215
    :cond_c
    new-instance v2, LOI/CDefTexts;

    invoke-direct {v2}, LOI/CDefTexts;-><init>()V

    iput-object v2, v0, LOI/CObjectCommon;->ocObject:LOI/CDefObject;

    .line 216
    invoke-virtual {v2, v1}, LOI/CDefObject;->load(LServices/CFile;)V

    :cond_d
    :goto_2
    return-void
.end method

.method public spriteDraw(LSprites/CSprite;LBanks/CImageBank;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "spr",
            "bank",
            "x",
            "y"
        }
    .end annotation

    return-void
.end method

.method public spriteGetMask()LSprites/CMask;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
