fn main() {
    println!("cargo:rustc-env=TRAIN_HOST={}", std::env::var("TARGET").unwrap());
    println!("cargo:rerun-if-changed=tasks.c");
    let tasks = cc::Build::new().file("tasks.c").static_crt(true).compile_intermediates();
    println!("cargo:rustc-env=TRAIN_TASKS={}", tasks[0].display());
    println!("cargo:rerun-if-changed=guard.c");
    let guard = cc::Build::new().file("guard.c").static_crt(true).compile_intermediates();
    println!("cargo:rustc-env=TRAIN_GUARD={}", guard[0].display());
    println!("cargo:rerun-if-changed=collections.c");
    let objects = cc::Build::new().file("collections.c").static_crt(true).compile_intermediates();
    println!("cargo:rustc-env=TRAIN_COLLECTIONS={}", objects[0].display());
}
