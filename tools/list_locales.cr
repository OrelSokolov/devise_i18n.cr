# Compile-time helper for the LOCALES macro in src/devise_i18n_cr.cr:
# prints sorted paths of the built-in locale dictionaries, one per
# line. A Crystal program instead of a shell `find | sort` pipeline —
# the macro command must run on every host OS (cmd.exe has neither
# POSIX find nor sort), and Dir.glob + sort are cross-platform.
dir = File.join(__DIR__, "..", "src", "locales")
Dir.glob(File.join(dir, "*.yml")).sort.each do |file|
  puts File.join(dir, File.basename(file))
end
