use std::env;
use android_logger::Config;
use log::LevelFilter;

// A simple "hello world" function that returns a greeting.
pub fn greet(name: String) -> String {
    format!("Hello, {}!", name)
}

pub fn init_logger() {
    env::set_var("RUST_BACKTRACE", "1");
    if cfg!(debug_assertions) {
        android_logger::init_once(
            Config::default().with_max_level(LevelFilter::Trace).with_tag("flutter_native"),
        );
    } else {
        android_logger::init_once(
            Config::default().with_max_level(LevelFilter::Error).with_tag("flutter_native"),
        );
    }
}