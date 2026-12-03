function pyenv
{
    env_root=${1:-$(pwd)/.venv}

    if [ "$env_root" == "$VIRTUAL_ENV" ]; then
        echo "Already active"
        deactivate=0
    else
        deactivate=1
        activate="$env_root/bin/activate"
        if [ ! -f "$activate" ]; then
            echo "Cound not find $activate"
            read -p "Create an env at $env_root? [y|N]" answer
            if [ "${answer^^}" == "Y" ]; then
                virtualenv -p python3 $env_root
            else
                return
            fi
        fi

        if [ "$VIRTUAL_ENV" ]; then
            deactivate
        fi

        . "$activate"
        export LD_LIBRARY_PATH=$env_root/lib
    fi

    shift
    if [ -z "$1" ]; then
        return
    fi

    $@

    if [ $deactivate ]; then
        deactivate
        unset LD_LIBRARY_PATH
    fi
}
