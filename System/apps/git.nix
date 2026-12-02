{ ... }:
{
  programs.git = {
    enable = true;
    config = {
      user = {
        name = "reason45";
        email = "340031061+reason45@users.noreply.github.com";
      };
      init.defaultBranch = "main";
      push.autoSetupRemote = true;
    };
  };
}
