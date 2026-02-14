{ inputs, config, nixpkgs, ...}:

{
	programs.steam = {
		enable = true;
		localNetworkGameTransfers.openFirewall = true;
	}

}
