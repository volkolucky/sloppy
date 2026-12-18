 

#include "packet.hpp"

 
#include <enet/enet.h>

 
#include <google/protobuf/descriptor.h>
#include <google/protobuf/message.h>
#include <google/protobuf/util/json_util.h>

 
#include "proto/PacketHead.pb.h"
#include "proto/cmdids.hpp"

inline void put_uint16(uint8_t *buf, uint16_t v) {
	v = ENET_HOST_TO_NET_16(v); memcpy(buf, &v, sizeof(v));
}
inline void put_uint32(uint8_t *buf, uint32_t v) {
	v = ENET_HOST_TO_NET_32(v); memcpy(buf, &v, sizeof(v));
}
inline uint16_t get_uint16(uint8_t *buf) {
	uint16_t v; memcpy(&v, buf, sizeof(v)); return ENET_NET_TO_HOST_16(v);
}
inline uint32_t get_uint32(uint8_t *buf) {
	uint32_t v; memcpy(&v, buf, sizeof(v)); return ENET_NET_TO_HOST_32(v);
}

const google::protobuf::Message *decode_packet(const ENetPacket *enetpacket, unsigned short *pcmdid) {
	if (!enetpacket || !pcmdid || !enetpacket->data || enetpacket->dataLength < 12 || enetpacket->dataLength > 4 * 1024 * 1024) return nullptr;
	uint16_t header_magic = get_uint16(enetpacket->data + 0);
	uint16_t cmdid = get_uint16(enetpacket->data + 2);
	uint16_t head_length = get_uint16(enetpacket->data + 4);
	uint32_t body_length = get_uint32(enetpacket->data + 6);
	if (header_magic != 0x4567 || head_length > enetpacket->dataLength - 12 ||
		body_length != enetpacket->dataLength - 12 - head_length) return nullptr;
	uint16_t footer_magic = get_uint16(enetpacket->data + 10 + head_length + body_length);
	if (footer_magic != 0x89ab) return nullptr;

	 
	 

	auto detail = cmdids::cmd_id_to_detail.find(cmdid);
	if (detail == cmdids::cmd_id_to_detail.end() || !detail->second || !detail->second->descriptor) return nullptr;
	PacketHead head;
	if (!head.ParseFromArray(enetpacket->data + 10, head_length)) return nullptr;
	const auto *prototype = google::protobuf::MessageFactory::generated_factory()->GetPrototype(detail->second->descriptor);
	if (!prototype) return nullptr;
	auto *body = prototype->New();
	if (!body->ParseFromArray(enetpacket->data + 10 + head_length, body_length)) { delete body; return nullptr; }

	*pcmdid = cmdid;

	return body;
}

ENetPacket *encode_packet(unsigned short cmdid, const google::protobuf::Message *body) {
	PacketHead head;
	head.set_packetid(cmdid);

	std::string serialized_head = head.SerializeAsString();
	std::string serialized_body = body->SerializeAsString();
	size_t total_serialized_size = 10 + serialized_head.length() + serialized_body.length() + 2;

	uint8_t *p = (uint8_t *)malloc(total_serialized_size);
	put_uint16(p + 0, 0x4567);
	put_uint16(p + 2, cmdid);
	size_t serialized_head_size = serialized_head.length();
	put_uint16(p + 4, serialized_head_size);
	size_t serialized_body_size = serialized_body.length();
	put_uint32(p + 6, serialized_body_size);
	memcpy(p + 10, serialized_head.data(), serialized_head_size);
	memcpy(p + 10 + serialized_head_size, serialized_body.data(), serialized_body_size);
	put_uint16(p + 10 + serialized_head_size + serialized_body_size, 0x89ab);

	ENetPacket *enet_packet = enet_packet_create(p, total_serialized_size, 0);
	free(p);

	return enet_packet;
}
