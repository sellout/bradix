### All available options for this file are listed in
### https://sellout.github.io/project-manager/options.xhtml
{config, ...}: {
  project = {
    name = "bradix";
    summary = "Braille-radix numbers";
  };

  programs.vale.vocab.${config.project.name}.accept = [
    "[Bb]radix"
    "dozenal"
    "hexidecimal"
    "unary"
  ];

  ## publishing
  services.github.settings.repository.private = false;
  services.github.settings.repository.topics = [];
}
