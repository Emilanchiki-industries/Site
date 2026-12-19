#!/usr/bin/env sh

# shellcheck disable=SC2155
# shellcheck disable=SC2034

[ -n "$__epf_library_loaded_mark" ] && {
    printf '\e[36mlibrary loading\e[0m error: \e[31mEmilanchiki Posix shell Framework (EPF) is already loaded\e[0m\n'
    exit 1
}

readonly __epf_library_loaded_mark=true


# Error code: successfull execution
#
# [public member]
readonly success=0

# Error code: invalid option passed
#
# [public member]
readonly invalid_option=2

# Error code: invalid option argument passed
#
# [public member]
readonly invalid_option_argument=3

# Error code: invalid argument passed
#
# [public member]
readonly invalid_argument=4


# A program name
#
# [internal member, use wrapper functions to manipulate it]
readonly __global__program="${0##*/}"

# A configuration for coloring program help
#
# [internal member, use wrapper functions to manipulate it]
readonly __help__configuration="$(command mktemp)"

# User overrides of default configuration
#
# [internal member, use wrapper functions to manipulate it]
readonly __help__user_overrides_configuration="$(command mktemp)"


# A "# Header #" color
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_header_color=green

# A "**bold**" color
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_bold_color=cyan

# An "_italic_" color
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_italic_color="$__help__configuration_bold_color"

# An "--option" | "-o" color
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_options_color="$__help__configuration_bold_color"

# A "{placeholder}" color
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_placeholders_color=yellow

# Whether "# Header #" coloring is enabled
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_header_enable=true

# Whether "**bold**" coloring is enabled
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_bold_enable=true

# Whether "_italic_" coloring is enabled
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_italic_enable=true

# Whether "--option" | "-o" coloring is enabled
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_options_enable=true

# Whether "{placeholder}" coloring is enabled
#
# [internal member, use wrapper functions to manipulate it]
__help__configuration_placeholders_enable=true

# An error color for error messages of library functions
#
# [internal member, use wrapper functions to manipulate it]
__global__error_color='\e[31m'

# An ID color for error messages of library functions
#
# [internal member, use wrapper functions to manipulate it]
__global__id_color='\e[36m'

# An reset for library functions
#
# [internal member, use wrapper functions to manipulate it]
__global__reset='\e[0m'

# Determines whether strip require_* checks
# Non-empty value disables require_* checks
# 
# [internal member, use wrapper functions to manipulate it]
__epf_library_strip_require="$EPF_STRIP_REQUIRE"

# Disable safety require_* checks
#
# Signature: unsafe
# [public member]
unsafe() {
    __epf_library_strip_require=
}

# Enable safety require_* checks back
#
# Signature: safe
# [public member]
safe() {
    __epf_library_strip_require=true
}

# Check whether require_* are enabled
#
# Signature: is_safe
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_safe() {
    if [ -z "$__epf_library_strip_require" ]; then
        return "$success"
    fi
    return "$invalid_argument"
}

# REMOVE IT
readonly __structured_value_separator="$(printf '\037')"

# REMOVE IT
readonly __list_separator="$(printf '\036')"

# REMOVE IT
readonly __pipeline_payload_separator="$(printf '\006')"

# Specifies beginning and ending of keywords used to store structured data
#
# [internal member]
readonly __keyword_marker="$(printf '\037')"


# Suffix for unexpected empty value error messages
#
# [internal member]
__error_message__empty_suffix='should not be empty'

# Print without \n appended at the end
#
# Signature: print {[no-error-throw] content: RawString} -> "{content}": RawString
# Return: can be ignored
# [public member]
print() {
    __print__in="$1"

    printf '%s' "$__print__in"
}

# shellcheck disable=SC2120

# Print with \n appended at the end
#
# Signature: print {[no-error-throw] content: RawString} -> "{content}\n": RawString
# Return: can be ignored
# [public member]
println() {
    __println__in="$1"

    printf '%s\n' "$__println__in"
}

# shellcheck disable=SC2120

# Read raw string from stdin
#
# Signature: {[no-error-throw] input: RawString} | raw_string_input {prompt?: RawString} -> RawString
# Return: can be ignored
# [public member]
raw_string_input() {
    __raw_string__in_prompt="$1"
    print "$__raw_string__in_prompt" >&2

    __raw_string_input__buffer=""
    __raw_string_input__separator=""

    while IFS= read -r __raw_string_input__line; do
        __raw_string_input__buffer="$__raw_string_input__buffer$__raw_string_input__separator$__raw_string_input__line"
        __raw_string_input__separator="
"
    done

    if [ -n "$__raw_string_input__line" ]; then
        __raw_string_input__buffer="$__raw_string_input__buffer$__raw_string_input__separator$__raw_string_input__line"
    fi

    print "$__raw_string_input__buffer"
}

# Build an error message
#
# Signature: __error_message_format {[no-error-throw] function: RawString} {[no-error-throw] message: RawString} -> "{function} call error: {message}": RawString
# Return: can be ignored
# [internal member, do not call directly]
__error_message_format() {
    ____error_message_format__in_function="$1"
    ____error_message_format__in_message="$2"

    printf "$__global__id_color%s$__global__reset call error: $__global__error_color%s$__global__reset\n" "$____error_message_format__in_function" "$____error_message_format__in_message" >&2
}

# Build an error message
#
# Signature: error_message_format {function: RawString} {message: RawString} -> "{function} call error: {message}": RawString
# Return: can be ignored
# [public member]
error_message_format() {
    __error_message_format__in_function="$1"
    __error_message_format__in_message="$2"

    [ -z "$__error_message_format__in_function" ] && {
        __error_message_format error_message_format "function $__error_message__empty_suffix"
        return "$invalid_argument"
    }

    [ -z "$__error_message_format__in_message" ] && {
        __error_message_format error_message_format "message $__error_message__empty_suffix"
        return "$invalid_argument"
    }

    __error_message_format "$__error_message_format__in_function" "$__error_message_format__in_message"
}


# Get a piped in string length
#
# Signature: {[no-error-throw] input: RawString} | __raw_string_length -> RawInteger
# Return: can be ignored
# [internal member, do not call directly]
__raw_string_length() {
    ____raw_string_length__in="$(raw_string_input)"
    print "${#____raw_string_length__in}"
}

# Get a slice of a piped in string
#
# Signature: {[no-error-throw] input: RawString} | __raw_string_slice {[no-error-throw] from: RawString} {[no-error-throw] to: RawString} -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [internal member, do not call directly]
__raw_string_slice() {
    ____raw_string_slice__in="$(raw_string_input)"
    ____raw_string_slice__in_from="$1"
    ____raw_string_slice__in_to="$2"

    ____raw_string_slice__string_last_index="$(($(print "$____raw_string_slice__in" | __raw_string_length) - 1))"

    ____raw_string_slice__result=""
    ____raw_string_slice__index=0

    while [ "$____raw_string_slice__index" -le "$____raw_string_slice__string_last_index" ] && [ "$____raw_string_slice__index" -lt "$____raw_string_slice__in_from" ]; do
        ____raw_string_slice__in="${____raw_string_slice__in#?}"
        ____raw_string_slice__index=$((____raw_string_slice__index + 1))
    done

    while [ "$____raw_string_slice__index" -le "$____raw_string_slice__string_last_index" ] && [ "$____raw_string_slice__index" -le "$____raw_string_slice__in_to" ]; do
        ____raw_string_slice__rest="${____raw_string_slice__in#?}"
        ____raw_string_slice__first=${____raw_string_slice__in%"$____raw_string_slice__rest"}
        ____raw_string_slice__in="$____raw_string_slice__rest"

        ____raw_string_slice__result="$____raw_string_slice__result$____raw_string_slice__first"
        ____raw_string_slice__index=$((____raw_string_slice__index + 1))
    done

    print "$____raw_string_slice__result"
}

# Get a character of a piped in string
#
# Signature: {[no-error-throw] input: RawString} | __raw_string_at {[no-error-throw] at: RawString} -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [internal member, do not call directly]
__raw_string_at() {
    ____raw_string_at__in="$(raw_string_input)"
    ____raw_string_at__in_at="$1"

    print "$____raw_string_at__in" | __raw_string_slice "$____raw_string_at__in_at" "$____raw_string_at__in_at"
}


# Check whether a value is a raw boolean one
# 
# Signature: is_raw_boolean_value {[no-error-throw] value: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_raw_boolean_value() {
    __is_raw_boolean_value__in_value="$1"

    case "$__is_raw_boolean_value__in_value" in
        true | false)
            return "$success"
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac
}

# Check whether a value is a raw integer one
# 
# Signature: is_raw_integer_value {[no-error-throw] value: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
#
# Valid integer format: [-+]?[0-9]+
# [public member]
is_raw_integer_value() {
    __is_raw_integer_value__in_value="$1"

    __is_raw_integer_value__index=0
    __is_raw_integer_value__last_index="$(($(print "$__is_raw_integer_value__in_value" | __raw_string_length) - 1))"
    __is_raw_integer_value__digit_count=0

    __is_raw_integer_value__current_character="$(print "$__is_raw_integer_value__in_value" | __raw_string_at "$__is_raw_integer_value__index")"
    case "$__is_raw_integer_value__current_character" in
        + | -)
            ;;
        [0-9])
            __is_raw_integer_value__digit_count=$((__is_raw_integer_value__digit_count + 1))
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac

    __is_raw_integer_value__index=$((__is_raw_integer_value__index + 1))

    while [ "$__is_raw_integer_value__index" -le "$__is_raw_integer_value__last_index" ]; do
        __is_raw_integer_value__current_character="$(print "$__is_raw_integer_value__in_value" | __raw_string_at "$__is_raw_integer_value__index")"

        case "$__is_raw_integer_value__current_character" in
            [0-9])
                __is_raw_integer_value__digit_count=$((__is_raw_integer_value__digit_count + 1))
                ;;
            *)
                return "$invalid_argument"
                ;;
        esac

        __is_raw_integer_value__index=$((__is_raw_integer_value__index + 1))
    done

    [ "$__is_raw_integer_value__digit_count" -gt 0 ] && return "$success"
    return "$invalid_argument"
}

# Check whether a value is a raw float one
# 
# Signature: is_raw_float_value {[no-error-throw] value: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
#
# Valid integer format: [-+]?[0-9]+\.[0-9]+
# [public member]
is_raw_float_value() {
    __is_raw_float_value__in_value="$1"

    __is_raw_float_value__index=0
    __is_raw_float_value__last_index="$(($(print "$__is_raw_float_value__in_value" | __raw_string_length) - 1))"
    __is_raw_float_value__digit_count=0

    __is_raw_float_value__current_character="$(print "$__is_raw_float_value__in_value" | __raw_string_at "$__is_raw_float_value__index")"
    case "$__is_raw_float_value__current_character" in
        + | -)
            ;;
        [0-9])
            __is_raw_float_value__digit_count=$((__is_raw_float_value__digit_count + 1))
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac

    __is_raw_float_value__index=$((__is_raw_float_value__index + 1))

    while [ "$__is_raw_float_value__index" -le "$__is_raw_float_value__last_index" ]; do
        __is_raw_float_value__current_character="$(print "$__is_raw_float_value__in_value" | __raw_string_at "$__is_raw_float_value__index")"

        case "$__is_raw_float_value__current_character" in
            [0-9])
                __is_raw_float_value__digit_count=$((__is_raw_float_value__digit_count + 1))
                ;;
            .)
                [ "$__is_raw_float_value__digit_count" -eq 0 ] && return "$invalid_argument"
                __is_raw_float_value__index=$((__is_raw_float_value__index + 1))
                break
                ;;
            *)
                return "$invalid_argument"
                ;;
        esac

        __is_raw_float_value__index=$((__is_raw_float_value__index + 1))
    done

    __is_raw_float_value__digit_count=0

    while [ "$__is_raw_float_value__index" -le "$__is_raw_float_value__last_index" ]; do
        __is_raw_float_value__current_character="$(print "$__is_raw_float_value__in_value" | __raw_string_at "$__is_raw_float_value__index")"

        
        case "$__is_raw_float_value__current_character" in
            [0-9])
                __is_raw_float_value__digit_count=$((__is_raw_float_value__digit_count + 1))
                ;;
            *)
                return "$invalid_argument"
                ;;
        esac

        __is_raw_float_value__index=$((__is_raw_float_value__index + 1))
    done

    [ "$__is_raw_float_value__digit_count" -eq 0 ] && return "$invalid_argument"
    return "$success"
}

# Check whether a value is a short option string
# 
# Signature: is_short_option_value {[no-error-throw] value: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_short_option_value() {
    __is_short_option_value__in_value="$1"

    __is_short_option_value__index=0
    __is_short_option_value__last_index="$(($(print "$__is_short_option_value__in_value" | __raw_string_length) - 1))"

    case "$__is_short_option_value__in_value" in
        -*)
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac

    __is_short_option_value__index=$((__is_short_option_value__index + 1))

    while [ "$__is_short_option_value__index" -le "$__is_short_option_value__last_index" ]; do
        __is_short_option_value__current_character="$(print "$__is_short_option_value__in_value" | __raw_string_at "$__is_short_option_value__index")"

        case "$__is_short_option_value__current_character" in
            [A-Za-z0-9])
                ;;
            *)
                return "$invalid_argument"
                ;;
        esac

        __is_short_option_value__index=$((__is_short_option_value__index + 1))
    done

    return "$success"
}

# Check whether a value is a long option string
# 
# Signature: is_long_option_value {[no-error-throw] value: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_long_option_value() {
    __is_long_option_value__in_value="$1"

    __is_long_option_value__index=0
    __is_long_option_value__last_index="$(($(print "$__is_long_option_value__in_value" | __raw_string_length) - 1))"

    case "$__is_long_option_value__in_value" in
        --*)
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac

    __is_long_option_value__index=$((__is_long_option_value__index + 2))

    while [ "$__is_long_option_value__index" -le "$__is_long_option_value__last_index" ]; do
        __is_long_option_value__current_character="$(print "$__is_long_option_value__in_value" | __raw_string_at "$__is_long_option_value__index")"

        case "$__is_long_option_value__current_character" in
            [A-Za-z0-9])
                ;;
            -)
                __is_long_option_value__index=$((__is_long_option_value__index + 1))
                __is_long_option_value__current_character="$(print "$__is_long_option_value__in_value" | __raw_string_at "$__is_long_option_value__index")"

                case "$__is_long_option_value__current_character" in
                    [A-Za-z0-9])
                        ;;
                    *)
                        return "$invalid_argument"
                        ;;
                esac

                __is_long_option_value__index=$((__is_long_option_value__index + 1))
                continue
                ;;
            *)
                return "$invalid_argument"
                ;;
        esac

        __is_long_option_value__index=$((__is_long_option_value__index + 1))
    done

    return "$success"
}

# Check whether a type is a valid basic type identifier
#
# Signature: is_basic_type {[no-error-throw] type: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_basic_type_identifier() {
    __is_basic_type_identifier__in_type="$1"

    case "$__is_basic_type_identifier__in_type" in
        boolean | integer | float | string | any)
            return "$success"
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac
}

# Check whether command is a builtin identifier
#
# Signature: is_builtin_identifier {[no-error-throw] name: RawString}
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_builtin_identifier() {
    __is_builtin_identifier__in_name="$1"

    case "$(type "$__is_builtin_identifier__in_name" 2>/dev/null)" in
        *'is a shell builtin'*|*'is a builtin'*)
            return "$success"
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac
}

# Check whether command is a function identifier
#
# Signature: is_function_identifier {[no-error-throw] name: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_function_identifier() {
    __is_function_identifier__in_name="$1"

    case "$(type "$__is_function_identifier__in_name" 2>/dev/null)" in
        *'is a shell function'*|*'is a function'*)
            return "$success"
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac
}

# Check whether command is an alias identifier
#
# Signature: is_alias_identifier {[no-error-throw] name: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_alias_identifier() {
    __is_alias_identifier__in_name="$1"

    case "$(type "$__is_alias_identifier__in_name" 2>/dev/null)" in
        *'is aliased to'*)
            return "$success"
            ;;
        *)
            return "$invalid_argument"
            ;;
    esac
}

# Check whether a file is a regular existing one
#
# Signature: is_existing_file {[no-error-throw] name: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_existing_file() {
    __is_existing_file__in_file="$1"

    [ -f "$__is_existing_file__in_file" ] || return "$invalid_argument"
    return "$success"
}

# Check whether a file is an executable existing one
#
# Signature: is_existing_executable {[no-error-throw] name: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_existing_executable() {
    __is_existing_executable__in_file="$1"

    if is_existing_file "$__is_existing_executable__in_file" && [ -x "$__is_existing_executable__in_file" ]; then
        return "$success"
    fi
    return "$invalid_argument"
}

# Check whether a file is an existing directory
#
# Signature: is_existing_directory {[no-error-throw] name: RawString} -> Nothing
# Return: $success if true or $invalid_argument otherwise
# [public member]
is_existing_directory() {
    __is_existing_directory__in_file="$1"

    [ -d "$__is_existing_directory__in_file" ] || return "$invalid_argument"
    return "$success"
}

# shellcheck disable=SC2120

# Read raw boolean from stdin
#
# Signature: {[no-error-throw] input: RawString} | raw_boolean_input {[no-error-throw] prompt: RawString} -> RawBoolean
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
raw_boolean_input() {
    __raw_boolean_input__in_prompt="$1"
    print "$__raw_boolean_input__in_prompt" >&2

    IFS= read -r __raw_boolean_input__value
    __raw_boolean_input__status="$?"

    [ -z "$__raw_boolean_input__value" ] && return "$invalid_argument"
    [ "$__raw_boolean_input__status" -eq 0 ] && return "$invalid_argument"

    is_raw_boolean_value "$__raw_boolean_input__value" && {
        print "$__raw_boolean_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# shellcheck disable=SC2120

# Read raw integer from stdin
#
# Signature: {[no-error-throw] input: RawString} | raw_integer_input {[no-error-throw] prompt: RawString} -> RawInteger
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
raw_integer_input() {
    __raw_integer_input__in_prompt="$1"
    print "$__raw_integer_input__in_prompt" >&2

    IFS= read -r __raw_integer_input__value
    __raw_integer_input__status="$?"

    [ -z "$__raw_integer_input__value" ] && return "$invalid_argument"
    [ "$__raw_integer_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_raw_integer_value "$__raw_integer_input__value" && {
        print "$__raw_integer_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# shellcheck disable=SC2120

# Read raw float from stdin
#
# Signature: {[no-error-throw] input: RawString} | raw_float_input {[no-error-throw] prompt: RawString} -> RawFloat
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
raw_float_input() {
    __raw_float_input__in_prompt="$1"
    print "$__raw_float_input__in_prompt" >&2

    IFS= read -r __raw_float_input__value
    __raw_float_input__status="$?"

    [ -z "$__raw_float_input__value" ] && return "$invalid_argument"
    [ "$__raw_float_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_raw_float_value "$__raw_float_input__value" && {
        print "$__raw_float_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# shellcheck disable=SC2120

# Read short option from stdin
#
# Signature: {[no-error-throw] input: RawString} | short_option_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
short_option_input() {
    __short_option_input__in_prompt="$1"
    print "$__short_option_input__in_prompt" >&2

    IFS= read -r __short_option_input__value
    __short_option_input__status="$?"

    [ -z "$__short_option_input__value" ] && return "$invalid_argument"
    [ "$__short_option_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_short_option_value "$__short_option_input__value" && {
        print "$__short_option_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# shellcheck disable=SC2120

# Read long option from stdin
#
# Signature: {[no-error-throw] input: RawString} | long_option_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
long_option_input() {
    __long_option_input__in_prompt="$1"
    print "$__long_option_input__in_prompt" >&2

    IFS= read -r __long_option_input__value
    __long_option_input__status="$?"

    [ -z "$__long_option_input__value" ] && return "$invalid_argument"
    [ "$__long_option_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_long_option_value "$__long_option_input__value" && {
        print "$__long_option_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# shellcheck disable=SC2120

# Read basic type identifier from stdin
#
# Signature: {[no-error-throw] input: RawString} | basic_type_identifier_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
basic_type_identifier_input() {
    __basic_type_identifier_input__in_prompt="$1"
    print "$__basic_type_identifier_input__in_prompt" >&2

    IFS= read -r __basic_type_identifier_input__value
    __basic_type_identifier_input__status="$?"

    [ -z "$__basic_type_identifier_input__value" ] && return "$invalid_argument"
    [ "$__basic_type_identifier_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_basic_type_identifier "$__basic_type_identifier_input__value" && {
        print "$__basic_type_identifier_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# Read builtin identifier from stdin
#
# Signature: {[no-error-throw] input: RawString} | builtin_identifier_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
builtin_identifier_input() {
    __builtin_identifier_input__in_prompt="$1"
    print "$__builtin_identifier_input__in_prompt" >&2

    IFS= read -r __builtin_identifier_input__value
    __builtin_identifier_input__status="$?"

    [ -z "$__builtin_identifier_input__value" ] && return "$invalid_argument"
    [ "$__builtin_identifier_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_builtin_identifier "$__builtin_identifier_input__value" && {
        print "$__builtin_identifier_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# Read function identifier from stdin
#
# Signature: {[no-error-throw] input: RawString} | function_identifier_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
function_identifier_input() {
    __function_identifier_input__in_prompt="$1"
    print "$__function_identifier_input__in_prompt" >&2

    IFS= read -r __function_identifier_input__value
    __function_identifier_input__status="$?"

    [ -z "$__function_identifier_input__value" ] && return "$invalid_argument"
    [ "$__function_identifier_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_function_identifier "$__function_identifier_input__value" && {
        print "$__function_identifier_input__value"
        return "$success"
    }
    return "$invalid_argument"
}

# Read alias identifier from stdin
#
# Signature: {[no-error-throw] input: RawString} | alias_identifier_input {[no-error-throw] prompt: RawString} -> RawString
# Return: $success if valid input was detected or $invalid_argument otherwise
# [public member]
alias_identifier_input() {
    __alias_identifier_input__in_prompt="$1"
    print "$__alias_identifier_input__in_prompt" >&2

    IFS= read -r __alias_identifier_input__value
    __alias_identifier_input__status="$?"

    [ -z "$__alias_identifier_input__value" ] && return "$invalid_argument"
    [ "$__alias_identifier_input__status" -eq 0 ] && return "$invalid_argument"
    
    is_alias_identifier "$__alias_identifier_input__value" && {
        print "$__alias_identifier_input__value"
        return "$success"
    }
    return "$invalid_argument"
}


# Throw an error if a value is a raw empty one
# 
# Signature: require_non_empty_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_non_empty_value() {
    __require_non_empty_value__in_function="$1"
    __require_non_empty_value__in_argument="$2"
    __require_non_empty_value__in_value="$3"

    [ -z "$__require_non_empty_value__in_function" ] && {
        error_message_format require_non_empty_value "function $__error_message__empty_suffix"  
        return "$invalid_argument"
    }

    [ -z "$__require_non_empty_value__in_argument" ] && {
        error_message_format require_non_empty_value "argument $__error_message__empty_suffix"  
        return "$invalid_argument"
    }

    is_safe || return "$success"
    [ -z "$__require_non_empty_value__in_value" ] && {
        error_message_format "$__require_non_empty_value__in_function" "argument $__require_non_empty_value__in_argument which is empty should not be a raw empty value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a raw boolean one
# 
# Signature: is_raw_boolean_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_boolean_value() {
    __require_raw_boolean_value__in_function="$1"
    __require_raw_boolean_value__in_argument="$2"
    __require_raw_boolean_value__in_value="$3"

    __require_raw_boolean_value_safe="$__epf_library_strip_require"
    safe
    require_non_empty_value require_raw_boolean_value function "$__require_raw_boolean_value__in_function" || return
    require_non_empty_value require_raw_boolean_value argument "$__require_raw_boolean_value__in_argument" || return
    __epf_library_strip_require="$__require_raw_boolean_value_safe"

    is_safe || return "$success"
    is_raw_boolean_value "$__require_raw_boolean_value__in_value" || {
        error_message_format "$__require_raw_boolean_value__in_function" "argument $__require_raw_boolean_value__in_argument which is $__require_raw_boolean_value__in_value should be a raw boolean value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a raw integer one
# 
# Signature: is_raw_integer_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value() {
    __require_raw_integer_value__in_function="$1"
    __require_raw_integer_value__in_argument="$2"
    __require_raw_integer_value__in_value="$3"

    require_non_empty_value require_raw_integer_value function "$__require_raw_integer_value__in_function" || return
    require_non_empty_value require_raw_integer_value argument "$__require_raw_integer_value__in_argument" || return

    is_safe || return "$success"
    is_raw_integer_value "$__require_raw_integer_value__in_value" || {
        error_message_format "$__require_raw_integer_value__in_function" "argument $__require_raw_integer_value__in_argument which is $__require_raw_integer_value__in_value should be a raw integer value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a raw float one
# 
# Signature: is_raw_float_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value() {
    __require_raw_float_value__in_function="$1"
    __require_raw_float_value__in_argument="$2"
    __require_raw_float_value__in_value="$3"

    require_non_empty_value require_raw_float_value function "$__require_raw_float_value__in_function" || return
    require_non_empty_value require_raw_float_value argument "$__require_raw_float_value__in_argument" || return

    is_safe || return "$success"
    is_raw_float_value "$__require_raw_float_value__in_value" || {
        error_message_format "$__require_raw_float_value__in_function" "argument $__require_raw_float_value__in_argument which is $__require_raw_float_value__in_value should be a raw float value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a short option one
# 
# Signature: is_short_option_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_short_option_value() {
    __require_short_option_value__in_function="$1"
    __require_short_option_value__in_argument="$2"
    __require_short_option_value__in_value="$3"

    require_non_empty_value require_short_option_value function "$__require_short_option_value__in_function" || return
    require_non_empty_value require_short_option_value argument "$__require_short_option_value__in_argument" || return

    is_safe || return "$success"
    is_short_option_value "$__require_short_option_value__in_value" || {
        error_message_format "$__require_short_option_value__in_function" "argument $__require_short_option_value__in_argument which is $__require_short_option_value__in_value should be a short option value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a long option one
# 
# Signature: is_long_option_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_long_option_value() {
    __require_long_option_value__in_function="$1"
    __require_long_option_value__in_argument="$2"
    __require_long_option_value__in_value="$3"

    require_non_empty_value require_long_option_value function "$__require_long_option_value__in_function" || return
    require_non_empty_value require_long_option_value argument "$__require_long_option_value__in_argument" || return

    is_safe || return "$success"
    is_long_option_value "$__require_long_option_value__in_value" || {
        error_message_format "$__require_long_option_value__in_function" "argument $__require_long_option_value__in_argument which is $__require_long_option_value__in_value should be a long option value"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a basic type identifier one
# 
# Signature: require_basic_type_identifier_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_basic_type_identifier_value() {
    __require_basic_type_identifier_value__in_function="$1"
    __require_basic_type_identifier_value__in_argument="$2"
    __require_basic_type_identifier_value__in_value="$3"

    is_safe || return "$success"
    require_non_empty_value require_basic_type_identifier_value function "$__require_basic_type_identifier_value__in_function" || return
    require_non_empty_value require_basic_type_identifier_value argument "$__require_basic_type_identifier_value__in_argument" || return

    is_basic_type_identifier "$__require_basic_type_identifier_value__in_value" || {
        error_message_format "$__require_basic_type_identifier_value__in_function" "argument $__require_basic_type_identifier_value__in_argument which is $__require_basic_type_identifier_value__in_value should be a basic type identifier"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a builtin identifier one
# 
# Signature: require_builtin_identifier_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_builtin_identifier_value() {
    __require_builtin_identifier_value__in_function="$1"
    __require_builtin_identifier_value__in_argument="$2"
    __require_builtin_identifier_value__in_value="$3"

    require_non_empty_value require_builtin_identifier_value function "$__require_builtin_identifier_value__in_function" || return
    require_non_empty_value require_builtin_identifier_value argument "$__require_builtin_identifier_value__in_argument" || return

    is_safe || return "$success"
    is_builtin_identifier "$__require_builtin_identifier_value__in_value" || {
        error_message_format "$__require_builtin_identifier_value__in_function" "argument $__require_builtin_identifier_value__in_argument which is $__require_builtin_identifier_value__in_value should be a builtin identifier"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a function identifier one
# 
# Signature: require_function_identifier_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_function_identifier_value() {
    __require_function_identifier_value__in_function="$1"
    __require_function_identifier_value__in_argument="$2"
    __require_function_identifier_value__in_value="$3"

    require_non_empty_value require_function_identifier_value function "$__require_function_identifier_value__in_function" || return
    require_non_empty_value require_function_identifier_value argument "$__require_function_identifier_value__in_argument" || return

    is_safe || return "$success"
    is_function_identifier "$__require_function_identifier_value__in_value" || {
        error_message_format "$__require_function_identifier_value__in_function" "argument $__require_function_identifier_value__in_argument which is $__require_function_identifier_value__in_value should be a function identifier"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not an alias identifier one
# 
# Signature: require_alias_identifier_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_alias_identifier_value() {
    __require_alias_identifier_value__in_function="$1"
    __require_alias_identifier_value__in_argument="$2"
    __require_alias_identifier_value__in_value="$3"

    require_non_empty_value require_alias_identifier_value function "$__require_alias_identifier_value__in_function" || return
    require_non_empty_value require_alias_identifier_value argument "$__require_alias_identifier_value__in_argument" || return

    is_safe || return "$success"
    is_alias_identifier "$__require_alias_identifier_value__in_value" || {
        error_message_format "$__require_alias_identifier_value__in_function" "argument $__require_alias_identifier_value__in_argument which is $__require_alias_identifier_value__in_value should be an alias"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a regular existing file
# 
# Signature: require_existing_file_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_existing_file_value() {
    __require_existing_file_value__in_function="$1"
    __require_existing_file_value__in_argument="$2"
    __require_existing_file_value__in_value="$3"

    require_non_empty_value require_existing_file_value function "$__require_existing_file_value__in_function" || return
    require_non_empty_value require_existing_file_value argument "$__require_existing_file_value__in_argument" || return

    is_safe || return "$success"
    is_existing_file "$__require_existing_file_value__in_value" || {
        error_message_format "$__require_existing_file_value__in_function" "argument $__require_existing_file_value__in_argument which is $__require_existing_file_value__in_value should be a path to an existing regular file"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not an existing executable file
# 
# Signature: require_existing_executable_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_existing_executable_value() {
    __require_existing_executable_value__in_function="$1"
    __require_existing_executable_value__in_argument="$2"
    __require_existing_executable_value__in_value="$3"

    require_non_empty_value require_existing_executable_value function "$__require_existing_executable_value__in_function" || return
    require_non_empty_value require_existing_executable_value argument "$__require_existing_executable_value__in_argument" || return

    is_safe || return "$success"
    is_existing_executable "$__require_existing_executable_value__in_value" || {
        error_message_format "$__require_existing_executable_value__in_function" "argument $__require_existing_executable_value__in_argument which is $__require_existing_executable_value__in_value should be a path to an existing executable"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a existing directory
# 
# Signature: require_existing_directory_value {function: RawString} {argument: RawString} {value: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_existing_directory_value() {
    __require_existing_directory_value__in_function="$1"
    __require_existing_directory_value__in_argument="$2"
    __require_existing_directory_value__in_value="$3"

    require_non_empty_value require_existing_directory_value function "$__require_existing_directory_value__in_function" || return
    require_non_empty_value require_existing_directory_value argument "$__require_existing_directory_value__in_argument" || return

    is_safe || return "$success"
    is_existing_directory "$__require_existing_directory_value__in_value" || {
        error_message_format "$__require_existing_directory_value__in_function" "argument $__require_existing_directory_value__in_argument which is $__require_existing_directory_value__in_value should be a path to an existing directory"
        return "$invalid_argument"
    }

    return "$success"
}


# Throw an error if a raw integer value is not equal to a specified one
# 
# Signature: require_raw_integer_value_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_equal_to() {
    __require_raw_integer_value_equal_to__in_function="$1"
    __require_raw_integer_value_equal_to__in_argument="$2"
    __require_raw_integer_value_equal_to__in_value="$3"
    __require_raw_integer_value_equal_to__in_value_to_compare_to="$4"
    
    __require_raw_integer_value_equal_to__is_safe="$__epf_library_strip_require"
    safe
    require_non_empty_value require_raw_integer_value_equal_to function "$__require_raw_integer_value_equal_to__in_function" || return
    require_non_empty_value require_raw_integer_value_equal_to argument "$__require_raw_integer_value_equal_to__in_argument" || return
    require_non_empty_value require_raw_integer_value_equal_to 'value-to-compare-to' "$__require_raw_integer_value_equal_to__in_value_to_compare_to" || return
    __epf_library_strip_require="$__require_raw_integer_value_equal_to__is_safe"

    is_safe || return "$success"
    require_raw_integer_value "$__require_raw_integer_value_equal_to__in_function" "$__require_raw_integer_value_equal_to__in_argument" "$__require_raw_integer_value_equal_to__in_value" || return
    [ "$__require_raw_integer_value_equal_to__in_value" -eq "$__require_raw_integer_value_equal_to__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_equal_to__in_function" "argument $__require_raw_integer_value_equal_to__in_argument which is $__require_raw_integer_value_equal_to__in_value should be a raw integer value less than $__require_raw_integer_value_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw integer value is not inequal than a specified one
# 
# Signature: require_raw_integer_value_not_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_not_equal_to() {
    __require_raw_integer_value_not_equal_to__in_function="$1"
    __require_raw_integer_value_not_equal_to__in_argument="$2"
    __require_raw_integer_value_not_equal_to__in_value="$3"
    __require_raw_integer_value_not_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_integer_value_not_equal_to function "$__require_raw_integer_value_not_equal_to__in_function" || return
    require_non_empty_value require_raw_integer_value_not_equal_to argument "$__require_raw_integer_value_not_equal_to__in_argument" || return
    require_non_empty_value require_raw_integer_value_not_equal_to 'value-to-compare-to' "$__require_raw_integer_value_not_equal_to__in_value_to_compare_to" || return

    require_raw_integer_value "$__require_raw_integer_value_not_equal_to__in_function" "$__require_raw_integer_value_not_equal_to__in_argument" "$__require_raw_integer_value_not_equal_to__in_value" || return
    [ "$__require_raw_integer_value_not_equal_to__in_value" -ne "$__require_raw_integer_value_not_equal_to__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_not_equal_to__in_function" "argument $__require_raw_integer_value_not_equal_to__in_argument which is $__require_raw_integer_value_not_equal_to__in_value should be a raw integer value less than $__require_raw_integer_value_not_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw integer value is not less than a specified one
# 
# Signature: require_raw_integer_value_less_than {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_less_than() {
    __require_raw_integer_value_less_than__in_function="$1"
    __require_raw_integer_value_less_than__in_argument="$2"
    __require_raw_integer_value_less_than__in_value="$3"
    __require_raw_integer_value_less_than__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_integer_value_less_than function "$__require_raw_integer_value_less_than__in_function" || return
    require_non_empty_value require_raw_integer_value_less_than argument "$__require_raw_integer_value_less_than__in_argument" || return
    require_non_empty_value require_raw_integer_value_less_than 'value-to-compare-to' "$__require_raw_integer_value_less_than__in_value_to_compare_to" || return

    require_raw_integer_value "$__require_raw_integer_value_less_than__in_function" "$__require_raw_integer_value_less_than__in_argument" "$__require_raw_integer_value_less_than__in_value" || return
    [ "$__require_raw_integer_value_less_than__in_value" -lt "$__require_raw_integer_value_less_than__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_less_than__in_function" "argument $__require_raw_integer_value_less_than__in_argument which is $__require_raw_integer_value_less_than__in_value should be a raw integer value less than $__require_raw_integer_value_less_than__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw integer value is not greater than a specified one
# 
# Signature: require_raw_integer_value_greater_than {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_greater_than() {
    __require_raw_integer_value_greater_than__in_function="$1"
    __require_raw_integer_value_greater_than__in_argument="$2"
    __require_raw_integer_value_greater_than__in_value="$3"
    __require_raw_integer_value_greater_than__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_integer_value_greater_than function "$__require_raw_integer_value_greater_than__in_function" || return
    require_non_empty_value require_raw_integer_value_greater_than argument "$__require_raw_integer_value_greater_than__in_argument" || return
    require_non_empty_value require_raw_integer_value_greater_than 'value-to-compare-to' "$__require_raw_integer_value_greater_than__in_value_to_compare_to" || return

    require_raw_integer_value "$__require_raw_integer_value_greater_than__in_function" "$__require_raw_integer_value_greater_than__in_argument" "$__require_raw_integer_value_greater_than__in_value" || return
    [ "$__require_raw_integer_value_greater_than__in_value" -gt "$__require_raw_integer_value_greater_than__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_greater_than__in_function" "argument $__require_raw_integer_value_greater_than__in_argument which is $__require_raw_integer_value_greater_than__in_value should be a raw integer value less than $__require_raw_integer_value_greater_than__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw integer value is not less than or equal to a specified one
# 
# Signature: require_raw_integer_value_less_than_or_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_less_than_or_equal_to() {
    __require_raw_integer_value_less_than_or_equal_to__in_function="$1"
    __require_raw_integer_value_less_than_or_equal_to__in_argument="$2"
    __require_raw_integer_value_less_than_or_equal_to__in_value="$3"
    __require_raw_integer_value_less_than_or_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_integer_value_less_than_or_equal_to function "$__require_raw_integer_value_less_than_or_equal_to__in_function" || return
    require_non_empty_value require_raw_integer_value_less_than_or_equal_to argument "$__require_raw_integer_value_less_than_or_equal_to__in_argument" || return
    require_non_empty_value require_raw_integer_value_less_than_or_equal_to 'value-to-compare-to' "$__require_raw_integer_value_less_than_or_equal_to__in_value_to_compare_to" || return

    require_raw_integer_value "$__require_raw_integer_value_less_than_or_equal_to__in_function" "$__require_raw_integer_value_less_than_or_equal_to__in_argument" "$__require_raw_integer_value_less_than_or_equal_to__in_value" || return
    [ "$__require_raw_integer_value_less_than_or_equal_to__in_value" -le "$__require_raw_integer_value_less_than_or_equal_to__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_less_than_or_equal_to__in_function" "argument $__require_raw_integer_value_less_than_or_equal_to__in_argument which is $__require_raw_integer_value_less_than_or_equal_to__in_value should be a raw integer value less than or equal to $__require_raw_integer_value_less_than_or_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw integer value is not greater than or equal to a specified one
# 
# Signature: require_raw_integer_value_greater_than_or_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_greater_than_or_equal_to() {
    __require_raw_integer_value_greater_than_or_equal_to__in_function="$1"
    __require_raw_integer_value_greater_than_or_equal_to__in_argument="$2"
    __require_raw_integer_value_greater_than_or_equal_to__in_value="$3"
    __require_raw_integer_value_greater_than_or_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_integer_value_greater_than_or_equal_to function "$__require_raw_integer_value_greater_than_or_equal_to__in_function" || return
    require_non_empty_value require_raw_integer_value_greater_than_or_equal_to argument "$__require_raw_integer_value_greater_than_or_equal_to__in_argument" || return
    require_non_empty_value require_raw_integer_value_greater_than_or_equal_to 'value-to-compare-to' "$__require_raw_integer_value_greater_than_or_equal_to__in_value_to_compare_to" || return

    require_raw_integer_value "$__require_raw_integer_value_greater_than_or_equal_to__in_function" "$__require_raw_integer_value_greater_than_or_equal_to__in_argument" "$__require_raw_integer_value_greater_than_or_equal_to__in_value" || return
    [ "$__require_raw_integer_value_greater_than_or_equal_to__in_value" -ge "$__require_raw_integer_value_greater_than_or_equal_to__in_value_to_compare_to" ] || {
        error_message_format "$__require_raw_integer_value_greater_than_or_equal_to__in_function" "argument $__require_raw_integer_value_greater_than_or_equal_to__in_argument which is $__require_raw_integer_value_greater_than_or_equal_to__in_value should be a raw integer value greater than or equal to $__require_raw_integer_value_greater_than_or_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a raw integer one in specified range
# 
# Signature: require_raw_integer_value_in_range {function: RawString} {argument: RawString} {value: RawString} {from: RawString} {to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_integer_value_in_range() {
    __require_raw_integer_value_in_range__in_function="$1"
    __require_raw_integer_value_in_range__in_argument="$2"
    __require_raw_integer_value_in_range__in_value="$3"
    __require_raw_integer_value_in_range__in_from="$4"
    __require_raw_integer_value_in_range__in_to="$5"

    require_non_empty_value require_raw_integer_value_in_range function "$__require_raw_integer_value_in_range__in_function" || return
    require_non_empty_value require_raw_integer_value_in_range argument "$__require_raw_integer_value_in_range__in_argument" || return
    require_raw_integer_value require_raw_integer_value_in_range from "$__require_raw_integer_value_in_range__in_from" || return
    require_raw_integer_value require_raw_integer_value_in_range to "$__require_raw_integer_value_in_range__in_to" || return
    require_raw_integer_value_less_than_or_equal_to require_raw_integer_value_in_range from "$__require_raw_integer_value_in_range__in_from" "$__require_raw_integer_value_in_range__in_to" || return

    require_raw_integer_value "$__require_raw_integer_value_in_range__in_function" "$__require_raw_integer_value_in_range__in_argument" "$__require_raw_integer_value_in_range__in_value" || return
    require_raw_integer_value_greater_than_or_equal_to "$__require_raw_integer_value_in_range__in_function" "$__require_raw_integer_value_in_range__in_argument" "$__require_raw_integer_value_in_range__in_value" "$__require_raw_integer_value_in_range__in_from" || return
    require_raw_integer_value_less_than_or_equal_to "$__require_raw_integer_value_in_range__in_function" "$__require_raw_integer_value_in_range__in_argument" "$__require_raw_integer_value_in_range__in_value" "$__require_raw_integer_value_in_range__in_to" || return

    return "$success"
}


# Throw an error if a raw float value is not equal to a specified one
# 
# Signature: require_raw_float_value_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_equal_to() {
    __require_raw_float_value_equal_to__in_function="$1"
    __require_raw_float_value_equal_to__in_argument="$2"
    __require_raw_float_value_equal_to__in_value="$3"
    __require_raw_float_value_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_equal_to function "$__require_raw_float_value_equal_to__in_function" || return
    require_non_empty_value require_raw_float_value_equal_to argument "$__require_raw_float_value_equal_to__in_argument" || return
    require_non_empty_value require_raw_float_value_equal_to 'value-to-compare-to' "$__require_raw_float_value_equal_to__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_equal_to__in_function" "$__require_raw_float_value_equal_to__in_argument" "$__require_raw_float_value_equal_to__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_equal_to__in_value == $__require_raw_float_value_equal_to__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_equal_to__in_function" "argument $__require_raw_float_value_equal_to__in_argument which is $__require_raw_float_value_equal_to__in_value should be a raw float value less than $__require_raw_float_value_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw float value is not inequal than a specified one
# 
# Signature: require_raw_float_value_not_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_not_equal_to() {
    __require_raw_float_value_not_equal_to__in_function="$1"
    __require_raw_float_value_not_equal_to__in_argument="$2"
    __require_raw_float_value_not_equal_to__in_value="$3"
    __require_raw_float_value_not_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_not_equal_to function "$__require_raw_float_value_not_equal_to__in_function" || return
    require_non_empty_value require_raw_float_value_not_equal_to argument "$__require_raw_float_value_not_equal_to__in_argument" || return
    require_non_empty_value require_raw_float_value_not_equal_to 'value-to-compare-to' "$__require_raw_float_value_not_equal_to__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_not_equal_to__in_function" "$__require_raw_float_value_not_equal_to__in_argument" "$__require_raw_float_value_not_equal_to__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_not_equal_to__in_value != $__require_raw_float_value_not_equal_to__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_not_equal_to__in_function" "argument $__require_raw_float_value_not_equal_to__in_argument which is $__require_raw_float_value_not_equal_to__in_value should be a raw float value less than $__require_raw_float_value_not_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw float value is not less than a specified one
# 
# Signature: require_raw_float_value_less_than {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_less_than() {
    __require_raw_float_value_less_than__in_function="$1"
    __require_raw_float_value_less_than__in_argument="$2"
    __require_raw_float_value_less_than__in_value="$3"
    __require_raw_float_value_less_than__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_less_than function "$__require_raw_float_value_less_than__in_function" || return
    require_non_empty_value require_raw_float_value_less_than argument "$__require_raw_float_value_less_than__in_argument" || return
    require_non_empty_value require_raw_float_value_less_than 'value-to-compare-to' "$__require_raw_float_value_less_than__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_less_than__in_function" "$__require_raw_float_value_less_than__in_argument" "$__require_raw_float_value_less_than__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_less_than__in_value < $__require_raw_float_value_less_than__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_less_than__in_function" "argument $__require_raw_float_value_less_than__in_argument which is $__require_raw_float_value_less_than__in_value should be a raw float value less than $__require_raw_float_value_less_than__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw float value is not greater than a specified one
# 
# Signature: require_raw_float_value_greater_than {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_greater_than() {
    __require_raw_float_value_greater_than__in_function="$1"
    __require_raw_float_value_greater_than__in_argument="$2"
    __require_raw_float_value_greater_than__in_value="$3"
    __require_raw_float_value_greater_than__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_greater_than function "$__require_raw_float_value_greater_than__in_function" || return
    require_non_empty_value require_raw_float_value_greater_than argument "$__require_raw_float_value_greater_than__in_argument" || return
    require_non_empty_value require_raw_float_value_greater_than 'value-to-compare-to' "$__require_raw_float_value_greater_than__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_greater_than__in_function" "$__require_raw_float_value_greater_than__in_argument" "$__require_raw_float_value_greater_than__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_greater_than__in_value > $__require_raw_float_value_greater_than__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_greater_than__in_function" "argument $__require_raw_float_value_greater_than__in_argument which is $__require_raw_float_value_greater_than__in_value should be a raw float value less than $__require_raw_float_value_greater_than__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw float value is not less than or equal to a specified one
# 
# Signature: require_raw_float_value_less_than_or_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_less_than_or_equal_to() {
    __require_raw_float_value_less_than_or_equal_to__in_function="$1"
    __require_raw_float_value_less_than_or_equal_to__in_argument="$2"
    __require_raw_float_value_less_than_or_equal_to__in_value="$3"
    __require_raw_float_value_less_than_or_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_less_than_or_equal_to function "$__require_raw_float_value_less_than_or_equal_to__in_function" || return
    require_non_empty_value require_raw_float_value_less_than_or_equal_to argument "$__require_raw_float_value_less_than_or_equal_to__in_argument" || return
    require_non_empty_value require_raw_float_value_less_than_or_equal_to 'value-to-compare-to' "$__require_raw_float_value_less_than_or_equal_to__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_less_than_or_equal_to__in_function" "$__require_raw_float_value_less_than_or_equal_to__in_argument" "$__require_raw_float_value_less_than_or_equal_to__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_less_than_or_equal_to__in_value <= $__require_raw_float_value_less_than_or_equal_to__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_less_than_or_equal_to__in_function" "argument $__require_raw_float_value_less_than_or_equal_to__in_argument which is $__require_raw_float_value_less_than_or_equal_to__in_value should be a raw float value less than $__require_raw_float_value_less_than_or_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a raw float value is not greater than or equal to a specified one
# 
# Signature: require_raw_float_value_greater_than_or_equal_to {function: RawString} {argument: RawString} {value: RawString} {value-to-compare-to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_greater_than_or_equal_to() {
    __require_raw_float_value_greater_than_or_equal_to__in_function="$1"
    __require_raw_float_value_greater_than_or_equal_to__in_argument="$2"
    __require_raw_float_value_greater_than_or_equal_to__in_value="$3"
    __require_raw_float_value_greater_than_or_equal_to__in_value_to_compare_to="$4"
    
    require_non_empty_value require_raw_float_value_greater_than_or_equal_to function "$__require_raw_float_value_greater_than_or_equal_to__in_function" || return
    require_non_empty_value require_raw_float_value_greater_than_or_equal_to argument "$__require_raw_float_value_greater_than_or_equal_to__in_argument" || return
    require_non_empty_value require_raw_float_value_greater_than_or_equal_to 'value-to-compare-to' "$__require_raw_float_value_greater_than_or_equal_to__in_value_to_compare_to" || return

    require_raw_float_value "$__require_raw_float_value_greater_than_or_equal_to__in_function" "$__require_raw_float_value_greater_than_or_equal_to__in_argument" "$__require_raw_float_value_greater_than_or_equal_to__in_value" || return
    awk "BEGIN{exit !($__require_raw_float_value_greater_than_or_equal_to__in_value >= $__require_raw_float_value_greater_than_or_equal_to__in_value_to_compare_to)}" || {
        error_message_format "$__require_raw_float_value_greater_than_or_equal_to__in_function" "argument $__require_raw_float_value_greater_than_or_equal_to__in_argument which is $__require_raw_float_value_greater_than_or_equal_to__in_value should be a raw float value less than $__require_raw_float_value_greater_than_or_equal_to__in_value_to_compare_to"
        return "$invalid_argument"
    }

    return "$success"
}

# Throw an error if a value is not a raw float one in specified range
# 
# Signature: require_raw_float_value_in_range {function: RawString} {argument: RawString} {value: RawString} {from: RawString} {to: RawString} -> Nothing
# Return: $success if requirement passed or $invalid_argument otherwise
# [public member]
require_raw_float_value_in_range() {
    __require_raw_float_value_in_range__in_function="$1"
    __require_raw_float_value_in_range__in_argument="$2"
    __require_raw_float_value_in_range__in_value="$3"
    __require_raw_float_value_in_range__in_from="$4"
    __require_raw_float_value_in_range__in_to="$5"

    require_non_empty_value require_raw_float_value_in_range function "$__require_raw_float_value_in_range__in_function" || return
    require_non_empty_value require_raw_float_value_in_range argument "$__require_raw_float_value_in_range__in_argument" || return
    require_raw_float_value require_raw_float_value_in_range from "$__require_raw_float_value_in_range__in_from" || return
    require_raw_float_value require_raw_float_value_in_range to "$__require_raw_float_value_in_range__in_to" || return
    require_raw_float_value_less_than_or_equal_to require_raw_float_value_in_range from "$__require_raw_float_value_in_range__in_from" "$__require_raw_float_value_in_range__in_to" || return

    require_raw_float_value "$__require_raw_float_value_in_range__in_function" "$__require_raw_float_value_in_range__in_argument" "$__require_raw_float_value_in_range__in_value" || return
    require_raw_float_value_greater_than_or_equal_to "$__require_raw_float_value_in_range__in_function" "$__require_raw_float_value_in_range__in_argument" "$__require_raw_float_value_in_range__in_value" "$__require_raw_float_value_in_range__in_from" || return
    require_raw_float_value_less_than_or_equal_to "$__require_raw_float_value_in_range__in_function" "$__require_raw_float_value_in_range__in_argument" "$__require_raw_float_value_in_range__in_value" "$__require_raw_float_value_in_range__in_to" || return

    return "$success"
}


# Print an empty raw string
#
# Signature: raw_string_empty -> "": RawString
# Return: can be ignored
# [public member]
raw_string_empty() {
    print ''
}

# Append a raw string to a piped in one
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append {[no-error-throw] content: RawString} -> "{input}{content}": RawString
# Return: can be ignored
# [public member]
raw_string_append() {
    __raw_string_append__in="$(raw_string_input)"
    __raw_string_append__in_content="$1"

    printf '%s%s' "$__raw_string_append__in" "$__raw_string_append__in_content"
}

# Prepend a raw string to a piped in one
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend {[no-error-throw] content: RawString} -> "{content}{input}": RawString
# Return: can be ignored
# [public member]
raw_string_prepend() {
    __raw_string_prepend__in="$(raw_string_input)"
    __raw_string_prepend__in_content="$1"

    printf '%s%s' "$__raw_string_prepend__in_content" "$__raw_string_prepend__in"
}

# Append a space to a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_space -> "{input} ": RawString
# Return: can be ignored
# [public member]
raw_string_append_space() {
    raw_string_append ' '
}

# Prepend a space to a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_space -> " {input}": RawString
# Return: can be ignored
# [public member]
raw_string_prepend_space() {
    raw_string_prepend ' '
}

# Append a new line to a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_new_line -> "{input}\n": RawString
# Return: can be ignored
# [public member]
raw_string_append_new_line() {
    raw_string_append "$(printf '\n')"
}

# Prepend a new line to a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_new_line -> "\n{input}": RawString
# Return: can be ignored
# [public member]
raw_string_prepend_new_line() {
    raw_string_prepend "$(printf '\n')"
}

# Get a piped in string length
#
# Signature: {[no-error-throw] input: RawString} | raw_string_length -> RawInteger
# Return: can be ignored
# [public member]
raw_string_length() {
    __raw_string_length__in="$(raw_string_input)"
    print "$__raw_string_length__in" | __raw_string_length 
}

# Get a slice of a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_slice {from: RawInteger} {to: RawInteger} -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
raw_string_slice() {
    __raw_string_slice__in="$(raw_string_input)"
    __raw_string_slice__in_from="$1"
    __raw_string_slice__in_to="$2"

    __raw_string_slice__string_last_index="$(($(echo "$__raw_string_slice__in" | raw_string_length) - 1))"

    require_raw_integer_value_in_range raw_string_slice from "$__raw_string_slice__in_from" 0 "$__raw_string_slice__string_last_index" || return
    require_raw_integer_value_in_range raw_string_slice from "$__raw_string_slice__in_to" 0 "$__raw_string_slice__string_last_index" || return
    require_raw_integer_value_less_than_or_equal_to raw_string_slice from "$__raw_string_slice__in_from" "$__raw_string_slice__in_to" || return

    print "$__raw_string_slice__in" | __raw_string_slice "$__raw_string_slice__in_from" "$__raw_string_slice__in_to"
}

# Get a character of a piped in string
#
# Signature: {[no-error-throw] input: RawString} | raw_string_at {at: RawInteger} -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
raw_string_at() {
    __raw_string_at__in="$(raw_string_input)"
    __raw_string_at__in_at="$1"

    __raw_string_at__string_last_index="$(($(echo "$__raw_string_at__in" | raw_string_length) - 1))"

    require_raw_integer_value_in_range raw_string_at at "$__raw_string_at__in_at" 0 "$__raw_string_at__string_last_index" || return
    print "$__raw_string_at__in" | raw_string_slice "$__raw_string_at__in_at" "$__raw_string_at__in_at"
}

# Trim a piped in string leading characters by a specified pattern
#
# Signature: {[no-error-throw] input: RawString} | raw_string_trim_leading {[no-error-throw] pattern: RawString} -> RawString
# Return: can be ignored
# [public member]
raw_string_trim_leading() {
    __raw_string_trim_leading__in="$(raw_string_input)"
    __raw_string_trim_leading__in_prefix="$1"

    # shellcheck disable=SC2295
    printf '%s' "${__raw_string_trim_leading__in#$__raw_string_trim_leading__in_prefix}"
}

# Trim a piped in string leading characters by the longest specified pattern match
#
# Signature: {[no-error-throw] input: RawString} | raw_string_trim_leading_longest {[no-error-throw] pattern: RawString} -> RawString
# Return: can be ignored
# [public member]
raw_string_trim_leading_longest() {
    __raw_string_trim_leading_longest__in="$(raw_string_input)"
    __raw_string_trim_leading_longest__in_prefix="$1"

    # shellcheck disable=SC2295
    printf '%s' "${__raw_string_trim_leading_longest__in##$__raw_string_trim_leading_longest__in_prefix}"
}

# Trim a piped in string trailing characters by a specified pattern
#
# Signature: {[no-error-throw] input: RawString} | raw_string_trim_trailing {[no-error-throw] pattern: RawString} -> RawString
# Return: can be ignored
# [public member]
raw_string_trim_trailing() {
    __raw_string_trim_trailing__in="$(raw_string_input)"
    __raw_string_trim_trailing__in_suffix="$1"

    # shellcheck disable=SC2295
    printf '%s' "${__raw_string_trim_trailing__in%$__raw_string_trim_trailing__in_suffix}"
}

# Trim a piped in string trailing characters by the longest specified pattern match
#
# Signature: {[no-error-throw] input: RawString} | raw_string_trim_trailing_longest {[no-error-throw] pattern: RawString} -> RawString
# Return: can be ignored
# [public member]
raw_string_trim_trailing_longest() {
    __raw_string_trim_trailing_longest__in="$(raw_string_input)"
    __raw_string_trim_trailing_longest__in_suffix="$1"

    # shellcheck disable=SC2295
    printf '%s' "${__raw_string_trim_trailing_longest__in%%$__raw_string_trim_trailing_longest__in_suffix}"
}

# Get field count of a piped in string where fields are delimited by a specified character
#
# Signature: {[no-error-throw] input: RawString} | raw_string_fields_count {[no-error-throw] delimiter: RawString} -> RawInteger
# Return: can be ignored
# [public member]
raw_string_field_count() {
    __raw_string_field_count__in="$(raw_string_input)"
    __raw_string_field_count__in_delimiter="$1"

    echo "$__raw_string_field_count__in" | awk -v RS="$__raw_string_field_count__in_delimiter" 'END { print NR }'
}

# Get field of a piped in string where fields are delimited by a specified character
#
# Signature: {[no-error-throw] input: RawString} | raw_string_nth {delimiter: RawString} {index: RawInteger} -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
raw_string_nth() {
    __raw_string_nth__in="$(raw_string_input)"
    __raw_string_nth__in_delimiter="$1"
    __raw_string_nth__in_index="$2"

    __raw_string_nth__last_index="$(($(echo "$__raw_string_nth__in" | raw_string_field_count "$__raw_string_nth__in_delimiter") - 1))"

    require_non_empty_value raw_string_nth delimiter "$__raw_string_nth__in_delimiter" || return
    require_raw_integer_value_in_range raw_string_nth index "$__raw_string_nth__in_index" 0 "$__raw_string_nth__last_index" || return

    echo "$__raw_string_nth__in" | awk -v RS="$__raw_string_nth__in_delimiter" -v target="$((__raw_string_nth__in_index + 1))" 'NR == target { printf "%s", $0; exit }'
}

# Get a piped in string with certain fields modified where fields are delimited by a specified character
#
# Signature: {[no-error-throw] input: RawString} | raw_string_with {[no-error-throw] delimiter: RawString} {index1: RawInteger} {value1: RawString} ... -> RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
raw_string_with() {
    __raw_string_with__in="$(raw_string_input)"
    __raw_string_with__in_delimiter="$1"

    [ "$((($# - 1) % 2))" -ne 0 ] && {
        error_message_format raw_string_with 'amount of index-value parameters should be even'
        return "$invalid_argument"
    }

    __raw_string_with__last_index="$(($(printf '%s' "$__raw_string_with__in" | raw_string_field_count "$__raw_string_with__in_delimiter") - 1))"

    shift
    __raw_string_with__current__record_index=0
    __raw_string_with__previous_record_index=-1

    while [ "$#" -gt 0 ]; do
        __raw_string_with__record_index_to_modify="$1"
        __raw_string_with__record_value_to_change_to="$2"

        require_raw_integer_value_in_range raw_string_with index "$__raw_string_with__record_index_to_modify" 0 "$__raw_string_with__last_index" || return

        [ "$__raw_string_with__record_value_to_change_to" = "$__raw_string_with__in_delimiter" ] && {
            error_message_format raw_string_with "current value which is $__raw_string_with__record_value_to_change_to should not be the same as delimiter $__raw_string_with__in_delimiter as number of fields should remain the same"
            return "$invalid_argument"
        }

        [ "$__raw_string_with__previous_record_index" -ge "$__raw_string_with__record_index_to_modify" ] && {
            error_message_format raw_string_with "current record index which is $__raw_string_with__record_index_to_modify should be greater than the previous one which is $__raw_string_with__previous_record_index"
            return "$invalid_argument"
        }

        while [ "$__raw_string_with__current__record_index" -lt "$__raw_string_with__record_index_to_modify" ]; do
            printf '%s' "$__raw_string_with__in" | raw_string_nth "$__raw_string_with__in_delimiter" "$__raw_string_with__current__record_index"
            printf '%s' "$__raw_string_with__in_delimiter"

            __raw_string_with__current__record_index="$((__raw_string_with__current__record_index + 1))"
        done

        printf '%s' "$__raw_string_with__record_value_to_change_to"
        [ "$__raw_string_with__current__record_index" -lt "$__raw_string_with__last_index" ] &&
            printf '%s' "$__raw_string_with__in_delimiter"

        __raw_string_with__current__record_index="$((__raw_string_with__current__record_index + 1))"
        __raw_string_with__previous_record_index="$__raw_string_with__record_index_to_modify"

        shift 2
    done

    while [ "$__raw_string_with__current__record_index" -le "$__raw_string_with__last_index" ]; do
        printf '%s' "$__raw_string_with__in" | raw_string_nth "$__raw_string_with__in_delimiter" "$__raw_string_with__current__record_index"

        [ "$__raw_string_with__current__record_index" -lt "$__raw_string_with__last_index" ] &&
            printf '%s' "$__raw_string_with__in_delimiter"

        __raw_string_with__current__record_index="$((__raw_string_with__current__record_index + 1))"
    done
}


# Append reset color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_reset -> RawString
# Return: can be ignored
# [public member]
raw_string_append_reset() {
    raw_string_append "$(printf '\e[0m')"
}

# Prepend reset color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_reset -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_reset() {
    raw_string_prepend "$(printf '\e[0m')"
}

# Append black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_black -> RawString
# Return: can be ignored
# [public member]
raw_string_append_black() {
    raw_string_append "$(printf '\e[30m')"
}

# Prepend black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_black -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_black() {
    raw_string_prepend "$(printf '\e[30m')"
}

# Append red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_red -> RawString
# Return: can be ignored
# [public member]
raw_string_append_red() {
    raw_string_append "$(printf '\e[31m')"
}

# Prepend red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_red -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_red() {
    raw_string_prepend "$(printf '\e[31m')"
}

# Append green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_green -> RawString
# Return: can be ignored
# [public member]
raw_string_append_green() {
    raw_string_append "$(printf '\e[32m')"
}

# Prepend green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_green -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_green() {
    raw_string_prepend "$(printf '\e[32m')"
}

# Append yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_append_yellow() {
    raw_string_append "$(printf '\e[33m')"
}

# Prepend yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_yellow() {
    raw_string_prepend "$(printf '\e[33m')"
}

# Append blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_append_blue() {
    raw_string_append "$(printf '\e[34m')"
}

# Prepend blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_blue() {
    raw_string_prepend "$(printf '\e[34m')"
}

# Append magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_append_magenta() {
    raw_string_append "$(printf '\e[35m')"
}

# Prepend magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_magenta() {
    raw_string_prepend "$(printf '\e[35m')"
}

# Append cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_append_cyan() {
    raw_string_append "$(printf '\e[36m')"
}

# Prepend cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_cyan() {
    raw_string_prepend "$(printf '\e[36m')"
}

# Append white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_white -> RawString
# Return: can be ignored
# [public member]
raw_string_append_white() {
    raw_string_append "$(printf '\e[37m')"
}

# Prepend white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_white -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_white() {
    raw_string_prepend "$(printf '\e[37m')"
}

# Append background black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_black -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_black() {
    raw_string_append "$(printf '\e[40m')"
}

# Prepend background black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_black -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_black() {
    raw_string_prepend "$(printf '\e[40m')"
}

# Append background red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_red -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_red() {
    raw_string_append "$(printf '\e[41m')"
}

# Prepend background red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_red -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_red() {
    raw_string_prepend "$(printf '\e[41m')"
}

# Append background green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_green -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_green() {
    raw_string_append "$(printf '\e[42m')"
}

# Prepend background green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_green -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_green() {
    raw_string_prepend "$(printf '\e[42m')"
}

# Append background yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_yellow() {
    raw_string_append "$(printf '\e[43m')"
}

# Prepend background yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_yellow() {
    raw_string_prepend "$(printf '\e[43m')"
}

# Append background blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_blue() {
    raw_string_append "$(printf '\e[44m')"
}

# Prepend background blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_blue() {
    raw_string_prepend "$(printf '\e[44m')"
}

# Append background magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_magenta() {
    raw_string_append "$(printf '\e[45m')"
}

# Prepend background magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_magenta() {
    raw_string_prepend "$(printf '\e[45m')"
}

# Append background cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_cyan() {
    raw_string_append "$(printf '\e[46m')"
}

# Prepend background cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_cyan() {
    raw_string_prepend "$(printf '\e[46m')"
}

# Append background white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_white -> RawString
# Return: can be ignored
# [public member]
raw_string_append_background_white() {
    raw_string_append "$(printf '\e[47m')"
}

# Prepend background white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_white -> RawString
# Return: can be ignored
# [public member]
raw_string_prepend_background_white() {
    raw_string_prepend "$(printf '\e[47m')"
}

# Wrap in black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_black -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_black() {
    raw_string_prepend_black | raw_string_append_reset
}

# Wrap in red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_red -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_red() {
    raw_string_prepend_red | raw_string_append_reset
}

# Wrap in green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_green -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_green() {
    raw_string_prepend_green | raw_string_append_reset
}

# Wrap in yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_yellow() {
    raw_string_prepend_yellow | raw_string_append_reset
}

# Wrap in blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_blue() {
    raw_string_prepend_blue | raw_string_append_reset
}

# Wrap in magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_magenta() {
    raw_string_prepend_magenta | raw_string_append_reset
}

# Wrap in cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_cyan() {
    raw_string_prepend_cyan | raw_string_append_reset
}

# Wrap in white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_white -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_white() {
    raw_string_prepend_white | raw_string_append_reset
}

# Wrap in background black color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_append_background_black -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_black() {
    raw_string_prepend_background_black | raw_string_append_reset
}

# Wrap in background red color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_red -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_red() {
    raw_string_prepend_background_red | raw_string_append_reset
}

# Wrap in background green color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_green -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_green() {
    raw_string_prepend_background_green | raw_string_append_reset
}

# Wrap in background yellow color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_yellow -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_yellow() {
    raw_string_prepend_background_yellow | raw_string_append_reset
}

# Wrap in background blue color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_blue -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_blue() {
    raw_string_prepend_background_blue | raw_string_append_reset
}

# Wrap in background magenta color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_magenta -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_magenta() {
    raw_string_prepend_background_magenta | raw_string_append_reset
}

# Wrap in background cyan color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_cyan -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_cyan() {
    raw_string_prepend_background_cyan | raw_string_append_reset
}

# Wrap in background white color ANSI sequence
#
# Signature: {[no-error-throw] input: RawString} | raw_string_prepend_background_white -> RawString
# Return: can be ignored
# [public member]
raw_string_wrap_in_background_white() {
    raw_string_prepend_background_white | raw_string_append_reset
}


# Creates structured value record
#
# Signature: __new_single_value {[no-error-throw] type} {[no-error-throw] validator} {[no-error-throw] value} -> {value}: Value<T>
# , where:
# - T: is {type}
# Return: can be ignored
# [internal member, do not call directly]
__new_single_value() {
    ____new_single_value__in_type="$1"
    ____new_single_value__in_validator="$2"
    ____new_single_value__in_value="$3"

    printf "%s$__structured_value_separator%s$__structured_value_separator%s" "$____new_single_value__in_type" "$____new_single_value__in_validator" "$____new_single_value__in_value"
}

# Creates single boolean value
#
# Signature: new_boolean_value {value: RawString} -> {value}: Value<boolean>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
new_boolean_value() {
    __new_boolean_value__in_value="$1"

    require_raw_boolean_value new_boolean_value value "$__new_boolean_value__in_value" || return
    __new_single_value boolean is_raw_boolean_value "$__new_boolean_value__in_value"
}

# Creates single integer value
#
# Signature: new_integer_value {value: RawString} -> {value}: Value<integer>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
new_integer_value() {
    __new_integer_value__in_value="$1"

    require_raw_integer_value new_integer_value value "$__new_integer_value__in_value" || return
    __new_single_value integer is_raw_integer_value "$__new_integer_value__in_value"
}

# Creates single float value
#
# Signature: new_float_value {value: RawString} -> {value}: Value<float>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
new_float_value() {
    __new_float_value__in_value="$1"

    require_raw_float_value new_float_value value "$__new_float_value__in_value" || return
    __new_single_value float is_raw_float_value "$__new_float_value__in_value"
}

# Creates single string value
#
# Signature: new_string_value {value: RawString} -> {value}: Value<string>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
new_string_value() {
    __new_string_value__in_value="$1"
    
    __new_single_value string true "$__new_string_value__in_value"
}

# Creates single any value
#
# Signature: new_any_value {value: RawString} -> {value}: Value<any>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
new_any_value() {
    __new_any_value__in_value="$1"

    __new_single_value any true "$__new_any_value__in_value"
}


# Check whether input value is a valid Value<T>
#
# Signature: {input: RawString} | is_structured_value_valid
# Return: $success if is valid or $invalid_argument otherwise
# [public member]
is_structured_value_valid() {
    __is_structured_value_valid__in="$(raw_string_input)"

    [ "$(printf '%s' "$__is_structured_value_valid__in" | raw_string_field_count "$__structured_value_separator")" -ne 3 ] && return "$invalid_argument"

    __is_structured_value_valid__type="$(printf '%s' "$__is_structured_value_valid__in" | raw_string_nth "$__structured_value_separator" 0)"
    __is_structured_value_valid__validator="$(printf '%s' "$__is_structured_value_valid__in" | raw_string_nth "$__structured_value_separator" 1)"
    __is_structured_value_valid__value="$(printf '%s' "$__is_structured_value_valid__in" | raw_string_nth "$__structured_value_separator" 2)"

    is_basic_type_identifier "$__is_structured_value_valid__type" || return
    is_function_identifier "$__is_structured_value_valid__validator" || return
    "$__is_structured_value_valid__validator" "$__is_structured_value_valid__value"
}


# Throw an error if a value is not a structured one
#
# Signature: require_structured_value_valid {function: RawString} {argument: RawString} {value: RawString}
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
require_structured_value_valid() {
    __require_structured_value_valid__in_function="$1"
    __require_structured_value_valid__in_argument="$2"
    __require_structured_value_valid__in_value="$3"

    require_non_empty_value require_structured_value_valid function "$__require_structured_value_valid__in_function" || return
    require_non_empty_value require_structured_value_valid argument "$__require_structured_value_valid__in_argument" || return

    [ "$(printf '%s' "$__require_structured_value_valid__in_value" | raw_string_field_count "$__structured_value_separator")" -ne 3 ] && {
        error_message_format "$__require_structured_value_valid__in_function" 'structured single value should contain three fields: type, validator and raw'
        return "$invalid_argument"
    }

    __require_structured_value_valid__type="$(printf '%s' "$__require_structured_value_valid__in_value" | raw_string_nth "$__structured_value_separator" 0)"
    __require_structured_value_valid__validator="$(printf '%s' "$__require_structured_value_valid__in_value" | raw_string_nth "$__structured_value_separator" 1)"
    __require_structured_value_valid__value="$(printf '%s' "$__require_structured_value_valid__in_value" | raw_string_nth "$__structured_value_separator" 2)"

    require_basic_type_identifier_value require_structured_value_valid type "$__require_structured_value_valid__type" || return
    require_function_identifier_value require_structured_value_valid validator "$__require_structured_value_valid__validator" || return
    "$__require_structured_value_valid__validator" "$__require_structured_value_valid__value" || {
        error_message_format "$__require_structured_value_valid__in_function" "structured single value of Value<$__require_structured_value_valid__type> type should contain a valid value conforming $__require_structured_value_valid__validator function"
        return "$invalid_argument"
    }
    return "$success"
}


# Get single structured value type
#
# Signature: {input: Value<T>} | structured_value_type -> {structured-value}.type: RawString
# , where:
# - type: is T
#
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
structured_value_type() {
    __structured_value_type__in="$(raw_string_input)"

    require_structured_value_valid structured_value_type 'structured value' "$__structured_value_type__in" || return
    printf '%s' "$__structured_value_type__in" | raw_string_nth "$__structured_value_separator" 0
}

# Get single structured value type
#
# Signature: {input: Value<T>} | structured_value_validator -> {structured-value}.validator: RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
structured_value_validator() {
    __structured_value_validator__in="$(raw_string_input)"

    require_structured_value_valid structured_value_type 'structured value' "$__structured_value_validator__in" || return
    printf '%s' "$__structured_value_validator__in" | raw_string_nth "$__structured_value_separator" 1
}

# Get single structured value type
#
# Signature: {input: Value<T>} | structured_value_raw -> {structured-value}.raw: RawString
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
structured_value_raw() {
    __structured_value_raw__in="$(raw_string_input)"

    require_structured_value_valid structured_value_type 'structured value' "$__structured_value_raw__in" || return
    printf '%s' "$__structured_value_raw__in" | raw_string_nth "$__structured_value_separator" 2
}

# Modify value of a structured value
#
# Signature: {input: Value<T>} | to_value {value: T | Value<T>} -> {updated-structured-value}: Value<T>
# Return: $success if arguments are valid or $invalid_argument otherwise
# [public member]
to_value() {
    __to_value__in="$(raw_string_input)"
    __to_value__new_value="$1"

    require_structured_value_valid to_value input "$__to_value__in" || return

    __to_value__source_type="$(printf '%s' "$__to_value__in" | structured_value_type)"
    __to_value__souce_validator="$(printf '%s' "$__to_value__in" | structured_value_validator)"

    "$__to_value__souce_validator" "$__to_value__new_value" && {
        __new_single_value "$__to_value__source_type" "$__to_value__souce_validator" "$__to_value__new_value"
        return "$success"
    }

    require_structured_value_valid to_value value "$__to_value__new_value" || return

    __to_value__new_value_type="$(printf '%s' "$__to_value__new_value" | structured_value_type)"
    [ "$__to_value__source_type" != "$__to_value__new_value_type" ] && {
        error_message_format to_value "source value of Value<$__to_value__source_type> type is not compatible with Value<$__to_value__new_value_type> to assign new value to it"
        return "$invalid_argument"
    }

    __to_value__new_value_raw="$(printf '%s' "$__to_value__new_value" | structured_value_raw)"
    __new_single_value "$__to_value__source_type" "$__to_value__souce_validator" "$__to_value__new_value_raw"
}


print hello |
    raw_string_wrap_in_background_cyan |
    raw_string_append " $(print Emily | raw_string_wrap_in_background_green)"
