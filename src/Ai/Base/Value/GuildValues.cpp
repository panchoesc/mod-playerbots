/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PlayerbotQueries.h"
#include "GuildValues.h"
#include "Playerbots.h"

uint8 PetitionSignsValue::Calculate()
{
    if (bot->GetGuildId())
        return 0;

    std::vector<Item*> petitions = AI_VALUE2(std::vector<Item*>, "inventory items", chat->FormatQItem(5863));
    if (petitions.empty())
        return 0;

    PreparedQueryResult result = CharacterDatabase.Query(
        CharacterStatement(CHAR_SEL_PETITION_SIGNERS, petitions.front()->GetGUID().GetCounter()));
    return result ? (uint8)result->GetRowCount() : 0;
}
