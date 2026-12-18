 

#pragma once

 
#include <enet/enet.h>

 
#include <google/protobuf/message.h>

 
extern const google::protobuf::Message *decode_packet(const ENetPacket *enetpacket, unsigned short *pcmdid);

extern ENetPacket *encode_packet(unsigned short cmdid, const google::protobuf::Message *body);
