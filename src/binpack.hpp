 

#include <string>
#include <cstdint>

struct Entry {
	uint8_t *data;
	size_t len;
};

 
 
extern const Entry *binpack_get_file(const std::string &key);
