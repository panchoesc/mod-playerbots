#pragma once

#include "AuthQueries.h"
#include "CharacterQueries.h"

// The registration manifest and callers use the same stable pool slots.
#define AC_MODULE_QUERY(name, index) inline constexpr auto name = static_cast<AdditionalCharacterStatements>(index);
#include "../../data/queries/characters.def"
#undef AC_MODULE_QUERY

#define AC_MODULE_QUERY(name, index) inline constexpr auto name = static_cast<AdditionalLoginStatements>(index);
#include "../../data/queries/auth.def"
#undef AC_MODULE_QUERY
