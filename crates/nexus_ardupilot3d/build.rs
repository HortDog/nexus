use khal_builder::KhalBuilder;
use std::path::PathBuf;

fn main() {
    let output_dir = PathBuf::from(std::env::var_os("OUT_DIR").expect("OUT_DIR")).join("shaders-spirv");
    KhalBuilder::from_dependency("nexus_ardupilot_shaders3d", true).build(output_dir);
}
