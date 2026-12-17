
# First update .gitmodules to desired branch/version
gd-update:
#	git submodule update --init --recursive
	git submodule sync -- godot-cpp
	git submodule update --init --remote --checkout -- godot-cpp

duckdb-update:
	wget https://github.com/duckdb/duckdb/releases/download/v2.0.1/duckdb-shared-libs-linux-amd64.tar.gz
	tar -xzf duckdb-shared-libs-linux-amd64.tar.gz duckdb.h libduckdb.so
	mv duckdb.h src/duckdb/duckdb.h
	mv libduckdb.so src/duckdb/libduckdb.so
	rm duckdb-shared-libs-linux-amd64.tar.gz
	wget https://github.com/duckdb/duckdb/releases/download/v2.0.1/duckdb-shared-libs-osx-universal.tar.gz
	tar -xzf duckdb-shared-libs-osx-universal.tar.gz libduckdb.dylib
	mv libduckdb.dylib src/duckdb/libduckdb.dylib
	rm duckdb-shared-libs-osx-universal.tar.gz

build-linux:
	scons platform=linux duckdb_lib_name=libduckdb.so -j8