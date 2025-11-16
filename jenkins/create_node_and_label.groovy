import hudson.model.*
import hudson.plugins.sshslaves.verifiers.*
import hudson.slaves.*
import hudson.slaves.EnvironmentVariablesNodeProperty.Entry
import jenkins.model.*

SshHostKeyVerificationStrategy hostKeyVerificationStrategy = new NonVerifyingKeyVerificationStrategy()
 
ComputerLauncher launcher = new hudson.plugins.sshslaves.SSHLauncher(
        "xinfintegwkrdv01b", // Host
        22, // Port
        "jenkins-slave", // Credentials
        (String)null, // JVM Options
        (String)null, // JavaPath
        (String)null, // Prefix Start Slave Command
        (String)null, // Suffix Start Slave Command
        210, // Connection Timeout in Seconds
        10, // Maximum Number of Retries
        15, // The number of seconds to wait between retries
        hostKeyVerificationStrategy // Host Key Verification Strategy
    )
 
// Define a "Permanent Agent"
Slave agent = new DumbSlave(
        "xinfintegwkrdv01b",
        "/home/jenkins-workspace",
        launcher)
agent.nodeDescription = "Jenkins Docker Agent"
agent.numExecutors = 2
agent.labelString = "Android Yann"
agent.mode = Node.Mode.EXCLUSIVE // Execute jobs only on affected slaves
agent.retentionStrategy = new RetentionStrategy.Always()
 
// Create a "Permanent Agent"
Jenkins.instance.addNode(agent)
 
return "Node has been created successfully."
