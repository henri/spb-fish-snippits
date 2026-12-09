
# one line command which setups up spb-brave-talk as a command to load the website : https://talk.brave.com/
# this function requires spb (start-private-browser) alias to be configured : https://github.com/henri/spb
# this function requires an alias 'start-private-browser' and 'spb' to be setup eg :
# alias --save start-private-browser="~/bin/start-private-browser.bash"
# alias --save spb="start-private-browser"


# run the following in a fish shell to configure for your shell : 
function spb-brave-talk
    set url_count 0
    set urls ( 
        while test (count $argv) -gt 0
            switch $argv[1]
                case '--template' '--new-template' '--edit-template' '--force-stop' '--browser' '--template-path' '--browser-path'
                    echo "$argv[1]"
                    echo "$argv[2]"
                    set --erase argv[1]
                case '--help' '--list' '-ls' '-l' '--list-templates' '--update' '--tor' '--list-browsers' '--configuration-variables' '--version'
                    echo "$argv[1]"
                    break
                case  '--standard' '--quite' '--quiet' '--verbose' '--about' '--licence'
                    echo "$argv[1]"
                case '*'
                    echo (echo "https://talk.brave.com/")
                    set url_count (math $url_count + 1)
            end
            set --erase argv[1]
        end
        if test $url_count -eq 0
            echo "https://talk.brave.com/"
        end
    )
   spb $urls
end 
funcsave spb-brave-talk

# usage example to open new brave talk session with default browser
# spb-brave-talk

# usage example to open new brave talk session with firefox as the browser
# spb-brave-talk --browser firefox

# todo : turn this into a fisher package rather than a gist
