PREFIX ?= /usr
BINDIR = $(PREFIX)/bin
LOGDIR = /var/log/aws-vpn
SYSCONFDIR = /etc/awsvpn

.PHONY: all install uninstall clean

all:

install:
	@echo "Installing scripts..."
	install -d $(DESTDIR)$(BINDIR)
	install -m755 scripts/aws-vpn-connect $(DESTDIR)$(BINDIR)/awsvpn
	install -m755 scripts/awsvpn-monitor $(DESTDIR)$(BINDIR)/awsvpn-monitor
	install -m755 scripts/aws-vpn-config $(DESTDIR)$(BINDIR)/awsvpn-config
	install -m755 scripts/aws-vpn-logger $(DESTDIR)$(BINDIR)/awsvpn-log
	install -m755 scripts/aws-vpn-analyze $(DESTDIR)$(BINDIR)/awsvpn-analyze
	install -m755 scripts/aws-vpn-connect-nosudo $(DESTDIR)$(BINDIR)/awsvpn-nosudo
	install -m755 scripts/awsvpn-debug $(DESTDIR)$(BINDIR)/awsvpn-debug
	install -m755 scripts/awsvpn-restart $(DESTDIR)$(BINDIR)/awsvpn-restart
	install -m755 scripts/awsvpn-reset $(DESTDIR)$(BINDIR)/awsvpn-reset

	@echo "Installing OpenVPN up-script..."
	install -m755 scripts/aws-vpn-multivpn-up $(DESTDIR)$(BINDIR)/aws-vpn-multivpn-up

	@echo "Installing NetworkManager dispatcher..."
	install -Dm755 scripts/50-aws-vpn-multivpn-dispatcher $(DESTDIR)/etc/NetworkManager/dispatcher.d/50-aws-vpn-multivpn

	@echo "Installing NetworkManager VPN plugin..."
	install -Dm755 nm-plugin/nm-awsvpn-service $(DESTDIR)$(PREFIX)/lib/nm-awsvpn-service
	install -Dm644 nm-plugin/nm-awsvpn-service.name $(DESTDIR)$(PREFIX)/lib/NetworkManager/VPN/nm-awsvpn-service.name
	install -Dm644 nm-plugin/nm-awsvpn-service.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/nm-awsvpn-service.conf
	install -Dm644 nm-plugin/nm-awsvpn-service.service $(DESTDIR)$(PREFIX)/lib/systemd/system/nm-awsvpn-service.service

	@echo "Installing systemd services..."
	install -Dm644 systemd/awsvpn.service $(DESTDIR)$(PREFIX)/lib/systemd/system/awsvpn.service
	install -Dm644 systemd/awsvpn-monitor.service $(DESTDIR)$(PREFIX)/lib/systemd/system/awsvpn-monitor.service
	install -Dm755 systemd/awsvpn-openvpn $(DESTDIR)$(PREFIX)/lib/systemd/systemd-awsvpn-openvpn
	install -Dm644 systemd/50-awsvpn-openvpn.rules $(DESTDIR)$(PREFIX)/lib/udev/rules.d/50-awsvpn-openvpn.rules

	@echo "Installing config directory..."
	install -d $(DESTDIR)$(SYSCONFDIR)
	install -m644 config/dns-domains.conf $(DESTDIR)$(SYSCONFDIR)/dns-domains.conf
	install -m644 config/wg-routes.conf $(DESTDIR)$(SYSCONFDIR)/wg-routes.conf

	@echo "Creating log directory..."
	install -d $(DESTDIR)$(LOGDIR)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/awsvpn
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-monitor
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-config
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-log
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-analyze
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-nosudo
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-debug
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-restart
	rm -f $(DESTDIR)$(BINDIR)/awsvpn-reset
	rm -f $(DESTDIR)$(BINDIR)/aws-vpn-multivpn-up
	rm -f $(DESTDIR)/etc/NetworkManager/dispatcher.d/50-aws-vpn-multivpn
	rm -f $(DESTDIR)$(PREFIX)/lib/nm-awsvpn-service
	rm -f $(DESTDIR)$(PREFIX)/lib/NetworkManager/VPN/nm-awsvpn-service.name
	rm -f $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/nm-awsvpn-service.conf
	rm -f $(DESTDIR)$(PREFIX)/lib/systemd/system/nm-awsvpn-service.service
	rm -f $(DESTDIR)$(PREFIX)/lib/systemd/system/awsvpn.service
	rm -f $(DESTDIR)$(PREFIX)/lib/systemd/system/awsvpn-monitor.service
	rm -f $(DESTDIR)$(PREFIX)/lib/systemd/systemd-awsvpn-openvpn
	rm -f $(DESTDIR)$(PREFIX)/lib/udev/rules.d/50-awsvpn-openvpn.rules

clean:
