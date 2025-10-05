# Module for Yazi subshell prompt (Sonico98/yazi-prompt.sh)
#
# Inspiration from activate.nu in Python virtualenv project.

def get-env [name: string]: nothing -> any {
    $env | get --optional $name
}

def old-prompt []: nothing -> any {
    get-env PROMPT_COMMAND | default ''
}

def prefix []: nothing -> string {
    get-env YAZI_PROMPT_PREFIX | default '(yazi) '
}

def suffix []: nothing -> string {
    get-env YAZI_PROMPT_SUFFIX | default ''
}

def subshell []: nothing -> bool {
    get-env YAZI_LEVEL | is-not-empty
}

def new-prompt []: nothing -> closure {
    # NOTE: you need to get previous prompt outside of the closure
    # and then reuse it, otherwise you get infinite recursion
    let prompt = old-prompt
    let type = ($prompt | describe)

    {||
        let text = if ($type =~ 'closure') {
            do $prompt
        } else {
            $prompt
        }

        if (subshell) {
            $'(prefix)($text)(suffix)'
        } else {
            $text
        }
    }
}

export-env {
    $env.PROMPT_COMMAND = new-prompt
}
