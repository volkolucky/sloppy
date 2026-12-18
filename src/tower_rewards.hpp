#pragma once
 
#include <fstream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
namespace tower_rewards {
struct Reward { int id=0; std::vector<std::pair<int,int>> items; };
using Key=std::pair<int,int>;
inline std::vector<std::string> split(const std::string &s) {
    std::vector<std::string> ret; std::string val;
    for(char c:s) { if(c=='\t'){ret.push_back(val);val.clear();}else val.push_back(c); }
    ret.push_back(val);return ret;
}
inline std::map<Key,Reward> load(const std::string &root) {
    std::map<Key,Reward> points;
    std::ifstream p(root+"/TransPointReward.tsv");
    std::string line;
    if(!p||!std::getline(p,line))throw std::runtime_error("CBT1 TransPointReward.tsv missing");
    while(std::getline(p,line)) {
        const auto a=split(line);
        if(a.size()<3||a[0].empty()||a[1].empty()||a[2].empty())continue;
        try {const int scene=std::stoi(a[0]),point=std::stoi(a[1]),id=std::stoi(a[2]);
            if(scene>0&&point>0&&id>0)points[{scene,point}].id=id;
        } catch(...) {throw std::runtime_error("invalid TransPointReward entry");}
    }
    std::map<int,std::vector<std::pair<int,int>>> rewards;
    std::ifstream in(root+"/RewardData.tsv");
    if(!in||!std::getline(in,line))throw std::runtime_error("CBT1 RewardData.tsv missing");
    while(std::getline(in,line)) {
        const auto a=split(line);
        if(a.size()<3||a[0].empty()||a[1].empty()||a[2].empty())continue;
        try {const int id=std::stoi(a[0]),item=std::stoi(a[1]),count=std::stoi(a[2]);
            if(id>0&&item>0&&count>0)rewards[id].push_back({item,count});
        } catch(...) {throw std::runtime_error("invalid RewardData entry");}
    }
    for(auto &p:points) {
        auto found=rewards.find(p.second.id);
        if(found==rewards.end())throw std::runtime_error("missing CBT1 reward ID: "+std::to_string(p.second.id));
        p.second.items=found->second;
    }
    return points;
}
}
