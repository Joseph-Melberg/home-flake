{ config, pkgs, ... }:
{
  # Makes it so that my capslock button is a ctrl button instead
  services.udev.extraHwdb = ''
  evdev:atkbd:*
    KEYBOARD_KEY_3a=leftctrl
'';
}
