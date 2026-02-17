
# ACL ETENDUE POUR SECURISER LES IMPRIMANTES
############################################
conf t

ip access-list extended ACL_PRINT

# Autoriser VLAN 10 (ADMIN) vers Imprimantes
permit tcp 192.168.10.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 9100
permit tcp 192.168.10.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 515
permit tcp 192.168.10.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 631

# Autoriser VLAN 20 (FINANCE)
permit tcp 192.168.20.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 9100
permit tcp 192.168.20.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 515
permit tcp 192.168.20.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 631

# Autoriser VLAN 30 (TECHNIQUE)
permit tcp 192.168.30.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 9100
permit tcp 192.168.30.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 515
permit tcp 192.168.30.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 631

# Autoriser VLAN 40 (DIRECTION)
permit tcp 192.168.40.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 9100
permit tcp 192.168.40.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 515
permit tcp 192.168.40.0 0.0.0.255 192.168.50.0 0.0.0.255 eq 631

# Autoriser ping vers imprimantes (optionnel)
permit icmp any 192.168.50.0 0.0.0.255 echo

# Bloquer tout autre trafic vers VLAN 50
deny ip any 192.168.50.0 0.0.0.255

# Autoriser le reste du trafic interne
permit ip any any

exit


# APPLIQUER L'ACL SUR L'INTERFACE VLAN 50
############################################
interface vlan 50
 ip access-group ACL_PRINT in
exit


# SAUVEGARDE
############################################
write memory
