if (nexacro) {
    nexacro.NexaLAP = {}
    nexacro.NexaLAP._projectNo = "AttendApp";
    nexacro.NexaLAP._NexaLAPServer_url = window.location.origin + ""; 
    // Server context path (empty = same origin). ex) window.location.origin + "/nexalapserver";

    if (nexacro.Environment) {
        nexacro.NexaLAP.init = function () {
            // NexaLAPServer Service Management
            nexacro._addService("NexaLAPServer", "bs", nexacro.NexaLAP._NexaLAPServer_url, "none", null, "", "0", "0");
        }
    }
}
