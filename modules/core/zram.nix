###################
### Swap Config ###
###################

{ ... }:

{

    # Config zram as swap
    zramSwap = {
	enable = true;
	algorithm = "zstd";
	memoryPercent = 50;
    };

}
