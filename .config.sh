# =============================================================================
# Adaka Configuration
# =============================================================================

# Docker Images (using latest tags - consider pinning for production)
WGEASY_IMAGE="ghcr.io/wg-easy/wg-easy:15"
PIHOLE_IMAGE="pihole/pihole:latest"
UNBOUND_IMAGE="mvance/unbound:1.22.0"
ARCANE_IMAGE="ghcr.io/getarcaneapp/manager:v2.17.1"
ADGUARD_IMAGE="adguard/adguardhome:latest"
FAIL2BAN_IMAGE="lscr.io/linuxserver/fail2ban:latest"
CADDY_IMAGE="caddy:2.11.7-alpine"
# 4get is pinned by digest as well as tag: it publishes no signed releases
FOURGET_IMAGE="luuul/4get:1.0.68@sha256:b3bfcddd2a067ec72da27ae3aaeee46a3f8572a052aac78fabf8ac8c1f982e6b"

# Directory paths
ADAKA_DIR="$HOME/.adaka"
WGEASY_DIR="$ADAKA_DIR/wg-easy"
PIHOLE_DIR="$ADAKA_DIR/pihole"
ADGUARD_DIR="$ADAKA_DIR/adguard"
UNBOUND_DIR="$ADAKA_DIR/unbound"
ARCANE_DIR="$ADAKA_DIR/arcane"
FAIL2BAN_DIR="$ADAKA_DIR/fail2ban"
CADDY_DIR="$ADAKA_DIR/caddy"

# Network configuration
# Note: Ensure these don't conflict with your local network
ADAKA_DEFAULT_NETWORK="10.8.1.0/24"
WGEASY_DEFAULT_NETWORK="192.168.100.0/24"
WGEASY_DEFAULT_DNS="pihole"

# Swap file created when the host has under 2 GB RAM and no swap
ADAKA_SWAP_SIZE="2G"

# Private (VPN-only) services are served by Caddy at <service>.$ADAKA_LOCAL_DOMAIN.
# .internal is reserved by ICANN for private use, so it never resolves publicly.
ADAKA_LOCAL_DOMAIN="adaka.internal"

# fail2ban SSH jail settings (blocks brute-force/bot login attempts)
FAIL2BAN_BANTIME="1h"
FAIL2BAN_FINDTIME="10m"
FAIL2BAN_MAXRETRY="5"

# Timezone detection with fallback
if command -v timedatectl &> /dev/null; then
    ADAKA_DEFAULT_TZ="$(timedatectl show --property=Timezone 2>/dev/null | cut -d= -f2)"
fi
ADAKA_DEFAULT_TZ="${ADAKA_DEFAULT_TZ:-UTC}"

# Container IP addresses (sequential within ADAKA_DEFAULT_NETWORK)
WGEASY_IPV4_ADDRESS="10.8.1.2"
PIHOLE_IPV4_ADDRESS="10.8.1.3"
ADGUARD_IPV4_ADDRESS="10.8.1.4"
UNBOUND_IPV4_ADDRESS="10.8.1.5"
ARCANE_IPV4_ADDRESS="10.8.1.6"
CADDY_IPV4_ADDRESS="10.8.1.7"
FOURGET_IPV4_ADDRESS="10.8.1.8"

# =============================================================================
# Note: The following are set via CLI arguments and cannot be configured here:
#   -p <password>        : Shared password for all web interfaces
#   -n <pihole|adguard>  : DNS blocker selection (default: pihole)
# =============================================================================