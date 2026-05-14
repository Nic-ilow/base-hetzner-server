locals {
  location_map = {
    "Helsinki" = "hel1"
    "Falkenstein" = "fsn1"
    "Nuremberg" = "fsn1"
    "Ashburn" = "ash"
    "Hillsboro" = "hil"
    "Singapore" = "sin"
  }
  
  server_map = {
    "SmallAMD"     = "cx22"
    "SmallAmpere"  = "cax11"
    "MediumAMD"    = "cx32"
    "MediumAmpere" = "cax21"
    "LargeAMD"     = "cx42"
    "LargeAmpere"  = "cax31"
    "SuperAMD"     = "cx52"
    "SuperAmpere"  = "cax41"
  }

  image_map = {
    "Ubuntu" = "ubuntu-24.04"
    "Fedora" = "fedora-43"
    "Debian" = "debian-13"
    "openSUSE" = "opensuse-16"
    "Rocky" = "rocky-10"
    "Alma" = "alma-10"
    "CentOS" = "centos-stream-10"
  }

}

