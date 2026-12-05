const concurrency = 8

export def --wrapped mcts [...args] {
    ls maps/* | par-each --threads $concurrency {
        let path = $in.name
        do {
            cd $path
            mct ...$args
        }
    }
}

export def clarify_toml [] {
    (ls maps/*/mct.toml
        | par-each --threads $concurrency { 
            let p = $in.name
            (
                open -r $p
                | str replace -ra '(?m)^\s*#.*(\r?\n|$)' ''
                | str replace -ra '(api_url|token|model) = ".*?"' '$1 = "@mct_$1"'
                | save $p -f
            )
        }
        | ignore
    )
}
