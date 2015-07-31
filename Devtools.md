Servo can connect to [Firefox's Developer Tools](https://developer.mozilla.org/en-US/docs/Tools), allowing you to troubleshoot JavaScript and CSS.

## Starting Servo with Devtools

You can use the `--devtools` option to have Servo open a Devtools port for you. For example:

    ./mach run --devtools 6000 --release http://mozilla.org

## Connecting from Firefox

Follow the [step on MDN](https://developer.mozilla.org/en-US/docs/Tools/Remote_Debugging/Firefox_for_Android#On_the_desktop_2) to enable remote debugging, then follow the [next step on MDN](https://developer.mozilla.org/en-US/docs/Tools/Remote_Debugging/Firefox_for_Android#On_the_desktop_4) to connect to Servo like a remote device.

## Connecting via WebIDE

@TODO https://developer.mozilla.org/en-US/docs/Tools/WebIDE/Setting_up_runtimes#Remote_runtime