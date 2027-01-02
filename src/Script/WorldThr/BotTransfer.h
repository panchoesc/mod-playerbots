#pragma once

#include "ObjectAccessor.h"
#include "Player.h"
#include "PlayerbotOperation.h"
#include "PlayerbotWorldThreadProcessor.h"
#include "Playerbots.h"
#include "WorldSession.h"
#include <functional>

// Map updates submit identifiers and immutable offer data. Resolve the bot
// again on the world thread and discard work from a previous login.
class BotTransfer final : public PlayerbotOperation
{
public:
    using Action = std::function<bool(Player*, PlayerbotAI*)>;

    BotTransfer(Player* player, Action action)
        : guid(player->GetGUID()), login(player->GetInGameTime()), run(std::move(action)) { }

    static bool Queue(Player* player, Action action)
    {
        return PlayerbotWorldThreadProcessor::instance().QueueOperation(
            std::make_unique<BotTransfer>(player, std::move(action)));
    }

    bool Execute() override
    {
        Player* player = ObjectAccessor::FindConnectedPlayer(guid);
        if (!player || !player->IsInWorld() || player->GetInGameTime() != login || !player->GetSession() ||
            player->GetSession()->NeedsTransferReload())
            return false;

        PlayerbotAI* ai = GET_PLAYERBOT_AI(player);
        return ai && run(player, ai);
    }

    ObjectGuid GetBotGuid() const override { return guid; }
    std::string GetName() const override { return "BotTransfer"; }

private:
    ObjectGuid guid;
    uint32 login;
    Action run;
};
