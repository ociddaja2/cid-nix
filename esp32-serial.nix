{ ... }:

{
  # akses /dev/ttyUSB*, /dev/ttyACM* tanpa root
  users.groups.dialout = { };
  users.users."ocidd".extraGroups = [ "networkmanager" "adbusers" "wheel" "dialout" ];

  # CP210x, CH340, CH9102, FTDI, USB-native Espressif (S2/S3/C3/C6)
  services.udev.extraRules = ''
    SUBSYSTEM=="tty", ATTRS{idVendor}=="10c4", ATTRS{idProduct}=="ea60", GROUP="dialout", MODE="0660"
    SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="7523", GROUP="dialout", MODE="0660"
    SUBSYSTEM=="tty", ATTRS{idVendor}=="1a86", ATTRS{idProduct}=="55d4", GROUP="dialout", MODE="0660"
    SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", GROUP="dialout", MODE="0660"
    SUBSYSTEM=="tty", ATTRS{idVendor}=="303a", GROUP="dialout", MODE="0660"
  '';
}
