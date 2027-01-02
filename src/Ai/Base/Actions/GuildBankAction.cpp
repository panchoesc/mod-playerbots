/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "GuildBankAction.h"
#include "BotTransfer.h"
#include "AiObjectContext.h"
#include "GuildMgr.h"
#include "PlayerbotAI.h"

bool GuildBankAction::Execute(Event event)
{
    std::string const text = event.getParam();
    if (text.empty())
        return false;

    if (!bot->GetGuildId() || (GetMaster() && GetMaster()->GetGuildId() != bot->GetGuildId()))
    {
        botAI->TellMaster("I'm not in your guild!");
        return false;
    }

    GuidVector gos = *botAI->GetAiObjectContext()->GetValue<GuidVector>("nearest game objects");
    for (GuidVector::iterator i = gos.begin(); i != gos.end(); ++i)
    {
        GameObject* go = botAI->GetGameObject(*i);
        if (!go || !bot->GetGameObjectIfCanInteractWith(go->GetGUID(), GAMEOBJECT_TYPE_GUILD_BANK))
            continue;

        return Execute(text, go);
    }

    botAI->TellMaster("Cannot find the guild bank nearby");
    return false;
}

bool GuildBankAction::Execute(std::string const text, GameObject* bank)
{
    bool result = true;

    std::vector<Item*> found = parseItems(text);
    if (found.empty())
        return false;

    for (std::vector<Item*>::iterator i = found.begin(); i != found.end(); i++)
    {
        Item* item = *i;
        if (item)
            result &= MoveFromCharToBank(item, bank);
    }

    return result;
}

bool GuildBankAction::MoveFromCharToBank(Item* item, GameObject* bank)
{
    return BotTransfer::Queue(bot, [bankGuid = bank->GetGUID(), itemGuid = item->GetGUID(),
        guildId = bot->GetGuildId(), bag = item->GetBagSlot(), slot = item->GetSlot()](Player* player, PlayerbotAI* ai)
    {
        Guild* guild = sGuildMgr->GetGuildById(guildId);
        Item* source = player->GetItemByPos(bag, slot);
        if (!guild || player->GetGuildId() != guildId || !source || source->GetGUID() != itemGuid ||
            !player->GetGameObjectIfCanInteractWith(bankGuid, GAMEOBJECT_TYPE_GUILD_BANK))
            return false;

        if (!guild->MemberHasTabRights(player->GetGUID(), 0, GUILD_BANK_RIGHT_DEPOSIT_ITEM))
        {
            ai->TellError("I cannot deposit items in the first guild bank tab");
            return false;
        }

        guild->SwapItemsWithInventory(player, false, 0, 255, bag, slot, 0);
        return true;
    });
}
