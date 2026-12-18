#pragma once
 
 
#include <algorithm>
#include <cmath>
#include <string>

namespace gameplay_rules {
struct Settings { bool god = false, free_stamina = false, free_cooldown = false; };
struct Stats { float hp=1, attack=1, defense=1; };
inline bool valid_base(float x) { return std::isfinite(x) && x > 0.0f && x < 99999.0f; }
inline Stats calculate(float hp, float atk, float def, int  ,
                       float hp_curve, float atk_curve, float def_curve) {
     
     
    hp = valid_base(hp) ? hp : 600.0f;
    atk = valid_base(atk) ? atk : 20.0f;
    def = valid_base(def) ? def : 35.0f;
    auto scale=[](float x) { return std::isfinite(x) && x > 0 && x < 1000 ? x : 1.0f; };
    return {std::clamp(hp*scale(hp_curve),1.0f,1000000.0f),
            std::clamp(atk*scale(atk_curve),1.0f,100000.0f),
            std::clamp(def*scale(def_curve),1.0f,1000000.0f)};
}
inline float apply_damage(float current_hp, float damage, bool god) {
    if (god || !std::isfinite(damage) || damage<=0) return current_hp;
    return std::max(0.0f,current_hp-std::min(damage,1000000.0f));
}
}
