 

 
#include <cstdio>
#include <cstdarg>

 
#include <replxx.hxx>

 
#include "log.hpp"

replxx::Replxx sloppy_rx;
thread_local CommandLog *active_command_log = nullptr;

void command_error(const std::string &message) {
    if (active_command_log) active_command_log->error = message;
}

void sloppy_log(const char *fmt, ...) {
	va_list va;
	va_start(va, fmt);
	int size = vsnprintf(NULL, 0, fmt, va);
	va_end(va);
	va_start(va, fmt);
	std::unique_ptr<char[]> buf(new char[size + 1]);
	vsnprintf(buf.get(), size + 1, fmt, va);
	va_end(va);
	if (active_command_log) {
		if (active_command_log->lines.size() < 1000) active_command_log->lines.emplace_back(buf.get());
	} else {
		sloppy_rx.print("%s\n", buf.get());
		fflush(stdout);
	}
}
