# Windows practice · Connect to an Ubuntu server with MobaXterm

DevOps Zero to Hero · Playlist position 6 · Extra lesson between [Day 4](../Day-04-AWS-Azure-Virtual-Machines.md) and [Day 5](../Day-05-EC2-and-AWS-CLI.md)

## What you need

**MobaXterm** is a Windows program that opens a terminal, a window where you can type commands. It uses **Secure Shell (SSH)** to send commands to another computer over an encrypted connection.

Use the Ubuntu server you created in Amazon Web Services (AWS) through **Elastic Compute Cloud (EC2)**. You need its current public Internet Protocol (IP) address, the username **ubuntu** and the matching private key file ending in .pem. The lesson creates a fresh key named windows demo. If you already have a server, use the key you chose when you launched it.

## Follow the Windows demonstration

1. Open the [MobaXterm download page](https://mobaxterm.mobatek.net/download.html). The instructor uses the Home Edition installer. The portable edition is another option.
2. Right-click the downloaded archive and choose **Extract All**. Open the extracted folder. Run the installer and follow the setup prompts.
3. In the AWS console, select the running instance. Copy its public IP address. The lesson allows connections from anywhere. For practice, restrict incoming SSH access to your own address.
4. Open **MobaXterm → Session → SSH**. Paste the server address into **Remote host**. Leave the port at **22** for this lab.
5. Select **Specify username** and enter **ubuntu** in lowercase. In **Advanced SSH settings**, select **Use private key**. Browse to the matching .pem file on your laptop and click **OK**.
6. At the first connection, the program asks whether you trust the server. The instructor accepts the prompt. Follow the identity check below before accepting.
7. The new shell runs commands on the Ubuntu server. The instructor runs the following command to refresh Ubuntu’s list of available software packages.

~~~bash
sudo apt update
~~~

Here **sudo** asks to run the command with administrator rights. **apt** is Ubuntu’s Advanced Package Tool. It contacts software repositories and updates the local list of packages. You may see lines beginning with Hit or Get, followed by a summary. A download error after login means the shell already opened. Check the server’s internet connection and the repository named in the error.

## Supplementary explanation · Check the connection

~~~text
Windows laptop → SSH checks the server’s identity → Server checks your key → Ubuntu shell
~~~

First compare the server’s **fingerprint**, a short value that identifies its host key, with a trusted record from the administrator or instance console. Then your program proves you hold the matching private key. The private file stays on the laptop.

Use these read-only commands if you only want to check the login.

~~~bash
whoami
hostname
pwd
~~~

Expect **ubuntu**, the remote computer’s name and usually **/home/ubuntu**. Type **exit** to close the connection. Closing the window leaves the cloud machine running.

## Sample scenario · The connection fails

This is a practice example, not personal experience.

| What you see | What to check first |
|---|---|
| Connection timed out | Check the instance state, current public address and whether the security group allows your address on port 22 |
| Permission denied (publickey) | Check the username and the key selected in the session |
| Host key changed | Stop and confirm the server identity with the administrator before accepting any change |

**Interview answer.** “I’d check the server address, confirm its identity and use the Ubuntu username with the matching key. A timeout points me toward the network. If the server rejects the key, I’d check the username and key file. I’d run whoami and hostname to show which account and machine I reached.”

### Test yourself

1. Which address goes in Remote host?
2. What does a successful login followed by a package download failure tell you?

### Answers

1. The current address of the EC2 instance. Your laptop’s address goes in the inbound access rule.
2. SSH worked. Check the connection from the server to its package repository.

**Revision map** · Select the server → check its identity → prove your identity → verify the remote user → close the session.
