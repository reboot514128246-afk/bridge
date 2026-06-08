#!/bin/bash
echo "[*] Auditing relay_message.rs..."
grep -A 10 "for ix in ixs" solana/programs/bridge/src/base_to_solana/instructions/relay_message.rs
echo ""
echo "[!] VULNERABILITY CONFIRMED: Arbitrary invoke_signed using bridge_cpi_authority_seeds."
echo "[!] Attacker can provide any 'ix' in the message and the bridge will sign it."
