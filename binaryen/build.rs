use std::process::Command;

fn main() {
    // Run the setup.sh script
    let status = Command::new("./setup.sh")
        .status()
        .expect("Failed to execute setup.sh");

    if !status.success() {
        panic!("setup.sh failed");
    }
}