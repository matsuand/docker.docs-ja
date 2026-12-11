%This is the change file for the original Docker's Documentation file.
%This is part of Japanese translation version for Docker's Documantation.

@x
            <th scope="row" class="text-left w-32">Description</th>
@y
            <th scope="row" class="text-left w-32">{{ T "Description" }}</th>
@z

@x
            <th scope="row" class="text-left w-32">Usage</th>
@y
            <th scope="row" class="text-left w-32">{{ T "Usage" }}</th>
@z

@x l.47
      {{ $heading := dict "level" 2 "text" "Description" }}
@y
      {{ $heading := dict "level" 2 "text" "内容説明" }}
@z

@x l.55
      {{ $heading := dict "level" 2 "text" "Commands" }}
@y
      {{ $heading := dict "level" 2 "text" "コマンド" }}
@z

@x
            <th scope="col" class="text-left">Command</th>
            <th scope="col" class="text-left">Description</th>
@y
            <th scope="col" class="text-left">{{ T "Command" }}</th>
            <th scope="col" class="text-left">{{ T "Description" }}</th>
@z

@x l.90
        {{ $heading := dict "level" 2 "text" "Options" }}
@y
        {{ $heading := dict "level" 2 "text" "オプション" }}
@z

@x l.94
                <th scope="col" class="p-2">Option</th>
                <th scope="col" class="p-2">Default</th>
                <th scope="col" class="p-2">Description</th>
@y
                <th scope="col" class="p-2">{{ T "Option" }}</th>
                <th scope="col" class="p-2">{{ T "Default" }}</th>
                <th scope="col" class="p-2">{{ T "Description" }}</th>
@z

@x l.136
        {{ $heading := dict "level" 2 "text" "Global options" }}
@y
        {{ $heading := dict "level" 2 "text" "グローバルオプション" }}
@z

@x l.145
                <th scope="col" class="p-2">Option</th>
                <th scope="col" class="p-2">Default</th>
                <th scope="col" class="p-2">Description</th>
@y
                <th scope="col" class="p-2">{{ T "Option" }}</th>
                <th scope="col" class="p-2">{{ T "Default" }}</th>
                <th scope="col" class="p-2">{{ T "Description" }}</th>
@z

@x l.178
      {{ $heading := dict "level" 2 "text" "Examples" }}
@y
      {{ $heading := dict "level" 2 "text" "利用例" }}
@z
