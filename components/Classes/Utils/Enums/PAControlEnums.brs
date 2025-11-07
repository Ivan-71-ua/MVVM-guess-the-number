function PAControlAction() as object
    controlAction = {
        finish: "finish"
        none: "none"
        pause: "pause"
        play: "play"
        prebuffer: "prebuffer"
        replay: "replay"
        resume: "resume"
        run: "run"
        skipcontent: "skipcontent"
        start: "start"
        stop: "stop"
        wait: "wait"
    }
    return controlAction
end function

function PAControlState() as object
    controlState = {
        buffering: "buffering"
        done: "done"
        error: "error"
        failed: "failed"
        init: "init"
        finished: "finished"
        loading: "loading"
        none: "none"
        paused: "paused"
        playing: "playing"
        ready: "ready"
        run: "run"
        running: "running"
        stop: "stop"
        stopped: "stopped"
    }
    return controlState
end function
