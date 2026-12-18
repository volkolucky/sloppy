#pragma once
 
#include <algorithm>
#include <cmath>
#include <cstdint>

namespace stamina_statue_rules {
 
 
inline int normalized_capacity(int configured) {
    return configured > 0 && configured <= 240 ? configured * 100 : configured;
}
inline int regenerate(int current, int maximum, int elapsed_ms) {
    if (maximum <= 0 || elapsed_ms <= 0) return current;
     
    const int gain=static_cast<int>(std::min<int64_t>(INT32_MAX,static_cast<int64_t>(elapsed_ms)*2500/1000));
    return std::clamp(static_cast<int>(std::min<int64_t>(maximum,static_cast<int64_t>(current)+gain)),0,maximum);
}
inline int apply_cost(int current, int maximum, float cost) {
    if (!std::isfinite(cost) || maximum <= 0) return current;
    const int delta=static_cast<int>(std::lround(std::clamp(cost,-100000.0f,100000.0f)));
    return static_cast<int>(std::clamp<int64_t>(static_cast<int64_t>(current)-delta,0,maximum));
}
inline bool within_radius(float dx,float dy,float dz,float radius=10.0f) {
    return std::isfinite(dx)&&std::isfinite(dy)&&std::isfinite(dz)&&
           dx*dx+dy*dy+dz*dz<=radius*radius;
}
}
