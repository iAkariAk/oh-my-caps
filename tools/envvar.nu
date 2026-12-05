export def --env set-envvar [--api_url: string = "", --token: string = "", --model: string = ""] {
    $env.mct_api_url = $api_url
    $env.mct_token = $token
    $env.mct_model = $model
}