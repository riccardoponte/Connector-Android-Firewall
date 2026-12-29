.class public final Lcom/connector/firewall/ui/CompactMenuLabel;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function2;
.field public final label:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/connector/firewall/ui/CompactMenuLabel;->label:Ljava/lang/String;
    return-void
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    move-object v0, p1
    check-cast v0, Landroidx/compose/runtime/Composer;
    iget-object v1, p0, Lcom/connector/firewall/ui/CompactMenuLabel;->label:Ljava/lang/String;
    const/4 v2, 0x2
    invoke-static {v0, v2}, Lcom/connector/firewall/ui/CompactHeader;->style(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextStyle;
    move-result-object v2
    invoke-static {v1, v2, v0}, Lcom/connector/firewall/ui/CompactHeader;->text(Ljava/lang/String;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;)V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
