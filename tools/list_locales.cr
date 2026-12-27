# Compile-time helper for the LOCALES macro in src/devise_i18n_cr.cr:
# prints sorted paths of the built-in locale dictionaries, one per
# line. A Crystal program instead of a shell `find | sort` pipeline —
# the macro command must run on every host OS (cmd.exe has neither
# POSIX find nor sort). Directory listing goes through Dir.children
# (an OS handle on the directory) rather than a glob pattern, so it is
# immune to / vs \ separator mismatches on Windows. Output is
# normalized to forward slashes: the LOCALES macro derives the locale
# name with a /-anchored basename regex and feeds the path to
# read_file, both of which are /-based.
dir = File.join(__DIR__, "..", "src", "locales")
files = Dir.children(dir).select(&.ends_with?(".yml")).sort
raise "no locale .yml files found in #{dir}" if files.empty?
files.each { |name| puts File.join(dir, name).gsub('\\', "/") }
