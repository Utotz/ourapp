package com.example.ourapp

import io.github.jan.supabase.auth.Auth
import io.github.jan.supabase.createSupabaseClient

val Supabase = createSupabaseClient(
    supabaseUrl = Config.SUPABASE_URL,
    supabaseKey = Config.SUPABASE_KEY
) {
    install(Auth)
}