.class public final Lcom/connector/firewall/ui/CompactMenuGlyph;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function2;
.field public static final INSTANCE:Lcom/connector/firewall/ui/CompactMenuGlyph;

.method static constructor <clinit>()V
    .registers 1
    new-instance v0, Lcom/connector/firewall/ui/CompactMenuGlyph;
    invoke-direct {v0}, Lcom/connector/firewall/ui/CompactMenuGlyph;-><init>()V
    sput-object v0, Lcom/connector/firewall/ui/CompactMenuGlyph;->INSTANCE:Lcom/connector/firewall/ui/CompactMenuGlyph;
    return-void
.end method

.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    move-object v0, p1
    check-cast v0, Landroidx/compose/runtime/Composer;
    const-string v1, "⋮"
    const/4 v2, 0x0
    invoke-static {v0, v2}, Lcom/connector/firewall/ui/CompactHeader;->style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    move-result-object v2
    invoke-static {v1, v2, v0}, Lcom/connector/firewall/ui/CompactHeader;->text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
