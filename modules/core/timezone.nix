#########################
### Timezone Settings ###
#########################

{ lib, ... }:

{

    # Default timezone setting
    time.timeZone = lib.mkDefault "America/Denver";

}
