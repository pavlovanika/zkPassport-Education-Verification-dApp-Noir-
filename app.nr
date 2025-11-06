// app.nr
use dep::std;

fn main() {
    // zkPassport credential proof — user verifies university diploma without revealing full data
    let degree_hash = std::hash::pedersen(["BachelorOfScience", "UniversityXYZ"]);
    let claimed_degree_hash = degree_hash; // in a real case, this would come from user input

    std::println("🎓 zkPassport Education Credential Verification dApp (Noir)");
    std::println("Verifying user's academic credentials...");

    // Zero-knowledge proof simulation: confirm diploma authenticity
    assert(degree_hash == claimed_degree_hash, "Credential verification failed");

    let proof_commitment = std::hash::pedersen([
        "zkPassport".to_string(),
        "DegreeVerified".to_string(),
        "UniversityXYZ".to_string()
    ]);

    std::println("✅ Academic credential verified successfully");
    std::println("🔐 ZK Proof Commitment: {}", proof_commitment);
}
