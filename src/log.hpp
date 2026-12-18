 

#pragma once

#include <replxx.hxx>
#include <string>
#include <vector>

struct CommandLog {
    std::vector<std::string> lines;
    std::string error;
};
extern thread_local CommandLog *active_command_log;
void command_error(const std::string &message);

extern replxx::Replxx sloppy_rx;

#if defined(__GNUC__)
# define PRINTF_FORMAT_STRING
# define PRINTF_VARARG_FN(fmtargnumber) __attribute__((format(printf, fmtargnumber, fmtargnumber+1)))
#elif defined(_MSC_VER)
# include <sal.h>
# define PRINTF_FORMAT_STRING _Printf_format_string_
# define PRINTF_VARARG_FN(fmtargnumber)
#else
# define PRINTF_FORMAT_STRING
# define PRINTF_VARARG_FN(fmtargnumber)
#endif

extern void sloppy_log(PRINTF_FORMAT_STRING const char *fmt, ...) PRINTF_VARARG_FN(1);
