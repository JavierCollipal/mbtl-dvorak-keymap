#!/bin/bash
# Quick installation script - run this with: sudo ./INSTALL_NOW.sh
# Created for wakibaka's MBTL competitive layout

set -e

echo "🎮 Installing MBTL Programmer Dvorak Layout..."
echo "═══════════════════════════════════════════════════════════"

# Copy layout file to system
echo "📝 Copying layout to /usr/share/X11/xkb/symbols/..."
cp mbtl_dvorak /usr/share/X11/xkb/symbols/mbtl_dvorak
chmod 644 /usr/share/X11/xkb/symbols/mbtl_dvorak
echo "✅ Layout file installed!"

# Create toggle script
echo "🔄 Creating toggle command..."
cat > /usr/local/bin/toggle-mbtl-dvorak << 'EOF'
#!/bin/bash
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
echo "✅ Toggle command created!"

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  ✅ INSTALLATION COMPLETE!                               ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "🎮 To activate the layout, run:"
echo "   toggle-mbtl-dvorak"
echo ""
echo "🔙 To switch back to QWERTY:"
echo "   toggle-mbtl-dvorak (again)"
echo ""
echo "🐾 Ready for competitive MBTL, nyaa~!"
