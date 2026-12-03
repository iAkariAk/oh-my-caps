(ls maps/*/mct.toml
    | par-each { 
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