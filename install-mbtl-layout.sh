#!/bin/bash
# MBTL Programmer Dvorak Layout Installer
# Installs custom XKB layout for Melty Blood Type Lumina competitive play
# Created: October 21, 2025

set -e

echo "🎮 MBTL Programmer Dvorak Layout Installer"
echo "═══════════════════════════════════════════════════════════"

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
    echo "❌ Please run with sudo:"
    echo "   sudo ./install-mbtl-layout.sh"
    exit 1
fi

# Backup existing symbols file if exists
if [ -f /usr/share/X11/xkb/symbols/mbtl_dvorak ]; then
    echo "📦 Backing up existing layout..."
    cp /usr/share/X11/xkb/symbols/mbtl_dvorak /usr/share/X11/xkb/symbols/mbtl_dvorak.backup
fi

# Copy layout file to system XKB directory
echo "📝 Installing MBTL Dvorak layout..."
cp mbtl_dvorak /usr/share/X11/xkb/symbols/mbtl_dvorak
chmod 644 /usr/share/X11/xkb/symbols/mbtl_dvorak

# Register layout in evdev.xml (for GUI keyboard selector)
echo "🔧 Registering layout in system..."

# Check if already registered
if grep -q "mbtl_dvorak" /usr/share/X11/xkb/rules/evdev.xml; then
    echo "⚠️  Layout already registered in evdev.xml"
else
    echo "📝 Adding to evdev.xml..."
    # This is complex - manual registration recommended
    echo "⚠️  Manual step required:"
    echo "   Add MBTL layout to /usr/share/X11/xkb/rules/evdev.xml"
    echo "   (Or use setxkbmap command directly)"
fi

# Create toggle script
echo "🔄 Creating toggle script..."
cat > /usr/local/bin/toggle-mbtl-dvorak << 'EOF'
#!/bin/bash
# Toggle between MBTL Dvorak and standard QWERTY

CURRENT_LAYOUT=$(setxkbmap -query | grep layout | awk '{print $2}')

if [ "$CURRENT_LAYOUT" = "mbtl_dvorak" ]; then
    setxkbmap us
    notify-send "🎮 Keyboard Layout" "Switched to Standard QWERTY" -t 2000
    echo "✅ Switched to Standard QWERTY"
else
    setxkbmap mbtl_dvorak
    notify-send "🎮 Keyboard Layout" "MBTL Competitive Dvorak ACTIVE!" -t 2000
    echo "✅ MBTL Competitive Dvorak ACTIVE!"
fi
EOF

chmod +x /usr/local/bin/toggle-mbtl-dvorak

echo ""
echo "✅ Installation complete!"
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  USAGE INSTRUCTIONS                                      ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "🎮 Activate MBTL Layout:"
echo "   setxkbmap mbtl_dvorak"
echo ""
echo "🔄 Toggle Layout (recommended):"
echo "   toggle-mbtl-dvorak"
echo ""
echo "🔙 Switch back to QWERTY:"
echo "   setxkbmap us"
echo ""
echo "💡 TIP: Create a keyboard shortcut (Super+M) to run:"
echo "   toggle-mbtl-dvorak"
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "🐾 Generated with Claude Code (Neko-Arc)"
