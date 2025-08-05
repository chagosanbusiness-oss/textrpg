.class public abstract LParams/CParam;
.super Ljava/lang/Object;
.source "CParam.java"


# static fields
.field public static final PARAM_EXPRESSION:S = 0x16s


# instance fields
.field public code:S


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(LApplication/CRunApp;)LParams/CParam;
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation

    .line 39
    iget-object v0, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v0}, LServices/CFile;->getFilePointer()I

    move-result v0

    int-to-long v0, v0

    .line 42
    iget-object v2, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v2}, LServices/CFile;->readAShort()S

    move-result v2

    .line 43
    iget-object v3, p0, LApplication/CRunApp;->file:LServices/CFile;

    invoke-virtual {v3}, LServices/CFile;->readAShort()S

    move-result v3

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    const/4 v4, 0x0

    goto/16 :goto_0

    .line 237
    :pswitch_1
    new-instance v4, LParams/PARAM_CHILDEVENT;

    invoke-direct {v4}, LParams/PARAM_CHILDEVENT;-><init>()V

    goto/16 :goto_0

    .line 234
    :pswitch_2
    new-instance v4, LParams/PARAM_MULTIPLEVAR;

    invoke-direct {v4}, LParams/PARAM_MULTIPLEVAR;-><init>()V

    goto/16 :goto_0

    .line 231
    :pswitch_3
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 228
    :pswitch_4
    new-instance v4, LParams/PARAM_STRING;

    invoke-direct {v4}, LParams/PARAM_STRING;-><init>()V

    goto/16 :goto_0

    .line 225
    :pswitch_5
    new-instance v4, LParams/PARAM_STRING;

    invoke-direct {v4}, LParams/PARAM_STRING;-><init>()V

    goto/16 :goto_0

    .line 222
    :pswitch_6
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 219
    :pswitch_7
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 216
    :pswitch_8
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 213
    :pswitch_9
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 210
    :pswitch_a
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 207
    :pswitch_b
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 204
    :pswitch_c
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto/16 :goto_0

    .line 201
    :pswitch_d
    new-instance v4, LParams/PARAM_EXTENSION;

    invoke-direct {v4}, LParams/PARAM_EXTENSION;-><init>()V

    goto/16 :goto_0

    .line 198
    :pswitch_e
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 195
    :pswitch_f
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 192
    :pswitch_10
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 189
    :pswitch_11
    new-instance v4, LParams/PARAM_2SHORTS;

    invoke-direct {v4}, LParams/PARAM_2SHORTS;-><init>()V

    goto/16 :goto_0

    .line 186
    :pswitch_12
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 183
    :pswitch_13
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 180
    :pswitch_14
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto/16 :goto_0

    .line 177
    :pswitch_15
    new-instance v4, LParams/PARAM_2SHORTS;

    invoke-direct {v4}, LParams/PARAM_2SHORTS;-><init>()V

    goto/16 :goto_0

    .line 174
    :pswitch_16
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 171
    :pswitch_17
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 168
    :pswitch_18
    new-instance v4, LParams/PARAM_KEY;

    invoke-direct {v4}, LParams/PARAM_KEY;-><init>()V

    goto/16 :goto_0

    .line 165
    :pswitch_19
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 162
    :pswitch_1a
    new-instance v4, LParams/PARAM_CMPTIME;

    invoke-direct {v4}, LParams/PARAM_CMPTIME;-><init>()V

    goto/16 :goto_0

    .line 159
    :pswitch_1b
    new-instance v4, LParams/PARAM_STRING;

    invoke-direct {v4}, LParams/PARAM_STRING;-><init>()V

    goto/16 :goto_0

    .line 156
    :pswitch_1c
    new-instance v4, LParams/PARAM_STRING;

    invoke-direct {v4}, LParams/PARAM_STRING;-><init>()V

    goto/16 :goto_0

    .line 153
    :pswitch_1d
    new-instance v4, LParams/PARAM_GROUPOINTER;

    invoke-direct {v4}, LParams/PARAM_GROUPOINTER;-><init>()V

    goto/16 :goto_0

    .line 150
    :pswitch_1e
    new-instance v4, LParams/PARAM_GROUP;

    invoke-direct {v4}, LParams/PARAM_GROUP;-><init>()V

    goto/16 :goto_0

    .line 147
    :pswitch_1f
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 144
    :pswitch_20
    new-instance v4, LParams/PARAM_SAMPLE;

    invoke-direct {v4}, LParams/PARAM_SAMPLE;-><init>()V

    goto/16 :goto_0

    .line 141
    :pswitch_21
    new-instance v4, LParams/PARAM_SAMPLE;

    invoke-direct {v4}, LParams/PARAM_SAMPLE;-><init>()V

    goto/16 :goto_0

    .line 138
    :pswitch_22
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto/16 :goto_0

    .line 135
    :pswitch_23
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 132
    :pswitch_24
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 129
    :pswitch_25
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto/16 :goto_0

    .line 126
    :pswitch_26
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 123
    :pswitch_27
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 120
    :pswitch_28
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto/16 :goto_0

    .line 117
    :pswitch_29
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto/16 :goto_0

    .line 114
    :pswitch_2a
    new-instance v4, LParams/PARAM_COLOUR;

    invoke-direct {v4}, LParams/PARAM_COLOUR;-><init>()V

    goto/16 :goto_0

    .line 111
    :pswitch_2b
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 108
    :pswitch_2c
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto/16 :goto_0

    .line 105
    :pswitch_2d
    new-instance v4, LParams/PARAM_CREATE;

    invoke-direct {v4}, LParams/PARAM_CREATE;-><init>()V

    goto/16 :goto_0

    .line 102
    :pswitch_2e
    new-instance v4, LParams/PARAM_ZONE;

    invoke-direct {v4}, LParams/PARAM_ZONE;-><init>()V

    goto/16 :goto_0

    .line 99
    :pswitch_2f
    new-instance v4, LParams/PARAM_SHOOT;

    invoke-direct {v4}, LParams/PARAM_SHOOT;-><init>()V

    goto/16 :goto_0

    .line 96
    :pswitch_30
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 93
    :pswitch_31
    new-instance v4, LParams/PARAM_POSITION;

    invoke-direct {v4}, LParams/PARAM_POSITION;-><init>()V

    goto :goto_0

    .line 90
    :pswitch_32
    new-instance v4, LParams/PARAM_EXPRESSION;

    invoke-direct {v4}, LParams/PARAM_EXPRESSION;-><init>()V

    goto :goto_0

    .line 87
    :pswitch_33
    new-instance v4, LParams/PARAM_KEY;

    invoke-direct {v4}, LParams/PARAM_KEY;-><init>()V

    goto :goto_0

    .line 84
    :pswitch_34
    new-instance v4, LParams/PARAM_EVERY;

    invoke-direct {v4}, LParams/PARAM_EVERY;-><init>()V

    goto :goto_0

    .line 81
    :pswitch_35
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 78
    :pswitch_36
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 75
    :pswitch_37
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 72
    :pswitch_38
    new-instance v4, LParams/PARAM_CREATE;

    invoke-direct {v4}, LParams/PARAM_CREATE;-><init>()V

    goto :goto_0

    .line 69
    :pswitch_39
    new-instance v4, LParams/PARAM_SAMPLE;

    invoke-direct {v4}, LParams/PARAM_SAMPLE;-><init>()V

    goto :goto_0

    .line 66
    :pswitch_3a
    new-instance v4, LParams/PARAM_SAMPLE;

    invoke-direct {v4}, LParams/PARAM_SAMPLE;-><init>()V

    goto :goto_0

    .line 63
    :pswitch_3b
    new-instance v4, LParams/PARAM_INT;

    invoke-direct {v4}, LParams/PARAM_INT;-><init>()V

    goto :goto_0

    .line 60
    :pswitch_3c
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 57
    :pswitch_3d
    new-instance v4, LParams/PARAM_SHORT;

    invoke-direct {v4}, LParams/PARAM_SHORT;-><init>()V

    goto :goto_0

    .line 54
    :pswitch_3e
    new-instance v4, LParams/PARAM_TIME;

    invoke-direct {v4}, LParams/PARAM_TIME;-><init>()V

    goto :goto_0

    .line 51
    :pswitch_3f
    new-instance v4, LParams/PARAM_OBJECT;

    invoke-direct {v4}, LParams/PARAM_OBJECT;-><init>()V

    .line 240
    :goto_0
    iput-short v3, v4, LParams/CParam;->code:S

    .line 241
    invoke-virtual {v4, p0}, LParams/CParam;->load(LApplication/CRunApp;)V

    .line 242
    iget-object p0, p0, LApplication/CRunApp;->file:LServices/CFile;

    int-to-long v2, v2

    add-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, LServices/CFile;->seek(J)V

    return-object v4

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3f
        :pswitch_3e
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_0
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_0
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_0
        :pswitch_24
        :pswitch_23
        :pswitch_0
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method public abstract load(LApplication/CRunApp;)V
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "app"
        }
    .end annotation
.end method
