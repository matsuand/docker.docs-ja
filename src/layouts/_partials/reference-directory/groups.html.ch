%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
  (dict "id" "cli" "title" "CLI references" "icon" "terminal")
  (dict "id" "api" "title" "APIs" "icon" "code")
  (dict "id" "formats" "title" "File formats and build checks" "icon" "file-text")
  (dict "id" "security" "title" "Security" "icon" "shield-check")
@y
  (dict "id" "cli" "title" "CLI リファレンス" "icon" "terminal")
  (dict "id" "api" "title" "API" "icon" "code")
  (dict "id" "formats" "title" "ファイルフォーマットとビルドチェック" "icon" "file-text")
  (dict "id" "security" "title" "セキュリティ" "icon" "shield-check")
@z

@x
    {{- if strings.HasPrefix .root "/reference/cli/docker/" -}}
@y
    {{- if strings.HasPrefix .root "/reference/cli/docker/" -}}
@z

@x
    {{- if strings.HasPrefix .root "/reference/cli/" -}}
@y
    {{- if strings.HasPrefix .root "/reference/cli/" -}}
@z

@x
    {{- else if strings.HasPrefix .root "/reference/api/" -}}
@y
    {{- else if strings.HasPrefix .root "/reference/api/" -}}
@z

@x
            {{- if eq $root "/reference/cli/docker" -}}
@y
            {{- if eq $root "/reference/cli/docker" -}}
@z

@x
            {{- else if eq $root "/reference/cli/sbx" -}}
@y
            {{- else if eq $root "/reference/cli/sbx" -}}
@z
