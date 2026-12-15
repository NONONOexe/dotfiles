{ ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user.name = "Keisuke ANDO";
      user.email = "ando_k@iwate-pu.ac.jp";
      core.editor = "nvim";
      init.defaultBranch = "main";
      commit.template = "~/.config/git/commit-template";
      push.autoSetupRemote = true;
      url."git@github.com:".insteadOf = "https://github.com/";
    };
  };

  home.file.".config/git/commit-template".text = ''
    
    # ============================== Format ==============================
    # :emoji: Subject
    #
    # Commit body...
    #
    # ============================== Emojis ==============================
    # 🎉  :tada:                Initial commit
    # ✨  :sparkles:            Introduce new feature
    # ⚡️  :zap:                 Improve performance
    # 🔥  :fire:                Remove code or files
    # 🐛  :bug:                 Fix a bug
    # 🩹  :adhesive_bandage:    Simple fix a non-critical issue
    # 📝  :memo:                Add or update documentation
    # 🔧  :wrench:              Add or update configuration files
    # 🚧  :construction:        Work in progress
    # ✅  :white_check_mark:    Add, update, or pass a test
    # ♻️  :recycle:             Refator code
    # 🚚  :truck:               Move or rename resources
    # 🎨  :art:                 Improve structure / Format of the code
    # 🔖  :bookmark:            Version tag
    # 🙈  :see_no_evil:         Add or update ignore files
    # ✏️  :pencil2:             Fix typos
    # 💬  :speech_balloon:      Add or update text and literals
    # 🌐  :globe_with_merdians: Internationalization and localization
    # 🚑️  :ambulance:           Critical hotfix
    # 🚀  :rocket:              Deploy stuff
  '';
}

