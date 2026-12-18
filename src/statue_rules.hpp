#pragma once
 
#include "tower_rewards.hpp"
#include <fstream>
#include <map>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
namespace statue_rules {
struct Level {int need=0, reward=0, stamina_bonus=0;};
inline std::map<int,Level> load_levels(const std::string &root) {
  std::ifstream file(root+"/CityLevelUpData.tsv");
  std::string line;
  if(!file||!std::getline(file,line))throw std::runtime_error("CityLevelUpData missing");
  std::map<int,Level> ret;
  while(std::getline(file,line)) {
    auto a=tower_rewards::split(line);
    if(a.size()<9 || a[0]!="3" || a[1]!="1")continue;
    const int lev=std::stoi(a[2]);
    Level next;
    if(!a[4].empty())next.need=std::stoi(a[4]);
    if(!a[5].empty())next.reward=std::stoi(a[5]);
    if(a[6]=="2" && !a[7].empty())next.stamina_bonus=std::stoi(a[7]);
    ret[lev]=next;
  }
  return ret;
}
inline std::map<int,std::vector<std::pair<int,int>>> load_rewards(const std::string &root) {
  std::ifstream file(root+"/RewardData.tsv");
  std::string line;
  if(!file||!std::getline(file,line))throw std::runtime_error("RewardData missing");
  std::map<int,std::vector<std::pair<int,int>>> ret;
  while(std::getline(file,line)) {
    auto a=tower_rewards::split(line);
    if(a.size()<3||a[0].empty())continue;
    int id=std::stoi(a[0]),item=std::stoi(a[1]),count=std::stoi(a[2]);
    if(id>0&&item>0&&count>0)ret[id].emplace_back(item,count);
  }
  return ret;
}
inline int bonus(int level,const std::map<int,Level> &levels) {
  int points=0;
  for(int l=2;l<=level;l++) {
    auto it=levels.find(l);
    if(it!=levels.end())points+=it->second.stamina_bonus;
  }
  return points*100;
}
}
