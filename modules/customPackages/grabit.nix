{ moduleWithSystem, ... }:
{

  flake.homeModules.extraPackages = moduleWithSystem (
    { inputs', ... }:
    { ... }:
    {
      home.packages = [ inputs'.grabit.packages.default ];
    }
  );

}
