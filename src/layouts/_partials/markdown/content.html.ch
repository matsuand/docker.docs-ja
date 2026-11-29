%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
  {{- $content = printf "See [%s](%s).\n" .Title .Params.sidebar.goto -}}
@y
  {{- $content = printf "[%s](%s) 参照\n" .Title .Params.sidebar.goto -}}
@z
