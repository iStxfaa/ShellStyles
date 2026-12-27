#
# /etc/fish/config.fish
#

if status is-interactive
    # Source aliases relative to this script's directory
    set -l script_dir (status filename | string replace -r '/[^/]+$' '')
    set -l aliases_file "$script_dir/aliases.fish"
    
    if test -f $aliases_file
        source $aliases_file
    end
end
