# Day 6 · Linux and shell scripting basics

DevOps Zero to Hero · Playlist position 8 · Source: English captions for 9jw9F6mcQDo

## What you’ll learn

You’ll learn what Linux does when a program needs hardware. Then you’ll open a terminal, move between folders, edit a file and check why a server might be slow.

For the practical work, use a Linux account where you can create files in your home folder. The instructor connects to an Ubuntu server using [Day 5’s SSH login](./Day-05-EC2-and-AWS-CLI.md). You can also practise on a local Ubuntu machine. Use a Linux shell for these commands. On Windows, connect to Ubuntu before you start.

The lesson introduces commands you can later put in a script. The longer shell scripting lessons come next.

## Why does a server need an operating system?

Imagine you open a shopping website. The web application needs a processor to calculate the bill. It needs memory to hold your cart while it works. It also needs a network connection to send you the result. Other customers may be shopping at the same time.

An **operating system (OS)** manages the hardware so programs can share it. The web developer can ask the operating system to read a file without writing separate code for every type of disk.

| Resource | Plain meaning | What the application uses it for |
|---|---|---|
| Central processing unit (CPU) | The processor that runs instructions | Calculate the total |
| Random access memory (RAM) | Working space for programs that are running | Keep the current cart ready to use |
| Storage | Space that keeps files after a program ends | Save a report |
| Input and output (I/O) | Data moving into or out of the computer | Receive an order and send a reply |

## What is Linux?

**Linux** is the kernel, the central part of the operating system. People also use the name Linux for a whole system built around that kernel. A **distribution** combines the kernel with libraries, commands and other software. Ubuntu, Debian, Fedora, CentOS and Red Hat Enterprise Linux are examples.

The instructor discusses open source, cost, security, speed and stability. **Open source** means the licence lets people inspect, change and share the source code under its terms. A company can use a free distribution on many servers. It may still choose to pay for support.

**Supplementary explanation.** A server’s speed depends on the application, hardware and settings. Security also depends on updates and who has access. When choosing a distribution, ask which versions the application supports and who will maintain the machines.

## What happens when a program asks for a file?

A **process** is a running copy of a program. A **system library** gives programs ready-made functions. For example, the C library, often called **libc**, provides functions that programs can use to open files. A **system call** is the way a program asks the kernel to do something that needs its help.

~~~text
Application → Library function → System call → Kernel → Storage device
Application ← File data or error ←──────────── Kernel ← Device response
~~~

1. The program gives the library a file path. A path is the address of a file or folder.
2. The library asks the kernel to open the file. The kernel checks whether the user has permission.
3. If the kernel needs data from the disk, a **device driver** helps it talk to the hardware.
4. The program gets data or an error. For example, if the account cannot read the file, the program can report **Permission denied**.

### The kernel’s four jobs in the lesson

| Job | What the kernel does | What you can observe |
|---|---|---|
| Process management | Decides which running program gets processor time | Several programs can make progress on one processor |
| Memory management | Assigns memory to programs and protects their separate spaces | Programs can run at the same time without sharing all their data |
| Device management | Uses drivers to communicate with devices | A program can read from a disk or send data over the network |
| Handling system calls | Checks and carries out requests from programs | A file request succeeds or returns an error the program can report |

**Supplementary clarification.** The lesson also mentions compilers and user programs. A compiler translates source code into another form a computer can use. A compiler runs like an ordinary program. You can use the commands below without installing a compiler.

## Terminal, shell and script

The **terminal** is the window. A **shell** is the program inside it that reads your commands. **Bash** stands for Bourne Again Shell. It is the shell used for this course.

When you type **ls**, the shell starts a program that lists files. The program asks the operating system for the names. The terminal displays the result. A **shell script** is a text file containing commands that the shell can run in order. A DevOps engineer can save a repeated set of checks in a script.

## Lab 1 · Find your way around the server

A **directory** is a folder. Your **working directory** is the folder where a command starts looking when you give it a short filename.

~~~bash
pwd
ls
ls -ltr
~~~

- **pwd** prints the working directory. The lesson starts in **/home/ubuntu**, the Ubuntu user’s home directory.
- **ls** lists visible names in the current directory. A blank result can mean there are no visible entries.
- **ls -ltr** combines three options. Lowercase **l** gives a long listing. **t** sorts by the last change to the file’s contents. **r** reverses the order so the most recently modified entries appear last.

**Sample scenario · Read a listing.** The following output is invented for practice. It is not personal experience.

~~~text
drwxr-xr-x 2 ubuntu ubuntu 4096 Jan 10 09:00 bundle
-rw-r--r-- 1 ubuntu ubuntu   15 Jan 10 09:05 test
~~~

The first **d** marks a directory. The dash at the start of the next line marks a regular file. The letters **r**, **w** and **x** mean read, write and execute. On a directory, execute allows you to pass through it. The next number counts links. The two ubuntu entries give the owner and the group. The next value gives the size in bytes. The last fields show the modification time and name.

**Supplementary correction.** The time shown here is usually the last modification time. The captions call it the creation time. Editing a file later can change the time shown. A directory’s own size also tells you little about the total size of all the files inside it.

### Move between folders

The instructor uses folders such as **bundle** and **test**. Your machine may have different folders. The following sample creates a separate practice area so the steps work on a fresh account.

**Sample scenario · Supplementary practice.** This exercise uses invented paths and is not personal experience. Start in your own Linux account. If **day6-lab** already exists, choose another unused name throughout the lab.

~~~bash
cd ~
mkdir day6-lab
cd day6-lab
mkdir bundle
cd bundle
mkdir test
cd test
pwd
~~~

**cd** means change directory. The tilde takes you to your home folder. **mkdir** makes a directory. Each time you create a directory, you stay where you are until you use cd.

| Command in order | Where you should be as the ubuntu user | Why |
|---|---|---|
| pwd after the setup | /home/ubuntu/day6-lab/bundle/test | You entered both nested folders |
| cd .. | /home/ubuntu/day6-lab/bundle | Two dots mean the parent folder |
| cd ../.. | /home/ubuntu | You moved up two more levels |
| cd day6-lab/bundle | /home/ubuntu/day6-lab/bundle | The slash separates the two folder names |

Run the following commands from **test** to check the table.

~~~bash
cd ..
pwd
cd ../..
pwd
cd day6-lab/bundle
pwd
ls -ltr
~~~

A path beginning with **/** starts at the top of the file system. A **relative path** such as **day6-lab/bundle** starts in the current directory. If the shell says **No such file or directory**, run **pwd** and **ls** before trying again. Linux treats **Test** and **test** as different names in this lab.

## Lab 2 · Create and edit a file

Check that you are in **day6-lab/bundle**. The lab uses the name **test** for a directory, so use a different name for the file you want to edit.

~~~bash
touch Abhishek
ls -ltr
vi notes.txt
~~~

**touch** creates an empty file if the name is new. If the file exists, touch updates its timestamps and keeps its contents. Look for a zero size next to the new file.

**vi** is a text editor. The instructor uses **vi test** and types a short greeting. Here we use **notes.txt** to keep the folder and file separate.

| Key to press inside vi | What happens |
|---|---|
| Esc | Return to normal mode, where keys tell the editor what to do |
| i | Enter insert mode, where keys add text |
| Type **Hi I am Abhishek** | The words appear in the editor |
| Esc | Finish typing text and return to normal mode |
| Type **:wq** and press Enter | Write the file to disk and quit the editor |

**Supplementary check.** If you opened the wrong file, press Esc, type **:q!** and press Enter to discard the changes from this session. To read the saved file, run the following commands.

~~~bash
cat notes.txt
ls -ltr
~~~

**cat** prints the file’s contents. Expect the greeting you typed and a file size greater than zero. If you see **:wq** inside the file, you were still in insert mode. Remove those characters, press Esc and try saving again.

## Lab 3 · Remove your practice files

**rm** removes a file. **rm -r** removes a directory and everything beneath it. The letter **r** here means recursive. The same letter in ls -ltr reverses the order. Each program defines its own options.

**Supplementary safety check.** Run the first two commands separately. Confirm the path ends in **day6-lab/bundle** and the files belong to this exercise. If any names are unfamiliar, stop and inspect them. Removing a file this way usually skips the desktop recycle bin.

~~~bash
pwd
ls -ltr
~~~

After you check the names, remove just the practice files and the empty test folder.

~~~bash
rm Abhishek
rm notes.txt
rm -r test
ls
~~~

If ls shows no visible entries, check for hidden files with **ls -a**. A single dot means the current directory. Two dots mean its parent. **Supplementary cleanup** uses **rmdir**, which removes a directory only when it is empty.

~~~bash
cd ..
rmdir bundle
cd ..
rmdir day6-lab
pwd
~~~

You should be back in your home folder. If rmdir reports **Directory not empty**, inspect the remaining files. Keep anything you did not create for the exercise.

## Lab 4 · Check a slow Linux machine

A developer says the application is slow. Check the machine before asking for a larger one. A full disk, busy processors and low memory need different fixes.

~~~bash
free -h
nproc
df -h
top
~~~

The original captions clearly name **free**, but the spoken option is unclear even in the raw caption file. **Supplementary clarification.** The example uses **-h** for sizes people can read easily. The lesson also demonstrates nproc, df and top.

| Command | Question it answers | What to read |
|---|---|---|
| free -h | How much memory can programs still use? | In the Mem row, start with **available**. Linux can reuse some memory it uses to keep frequently read data nearby |
| nproc | How many processing units are available to this process? | The lesson’s machine reports 1. A larger number tells you how many are available, not how busy they are |
| df -h | Which file system is running out of storage? | Find **Mounted on**, the folder where that file system appears. Read **Avail** and **Use%** on the same row |
| top | Which running programs are using the most processor time or memory? | Check the processor summary and the process rows. Look at the process identifier (PID), program name, **%CPU** and **%MEM**. Press **q** to quit |

**Supplementary correction.** Use top for a live view of processes. Use df to check disk space. A machine can have plenty of memory left and still fail to save a file.

### Sample scenario · A report stops saving

This is a fictional practice incident, not personal experience. A developer reports that the application can read old reports but cannot save a new one.

~~~text
free -h    → 2 GiB available
nproc      → 2
df -h      → /data has 0 available and shows 100% use
top        → processors are mostly idle
~~~

A **gibibyte (GiB)** is a unit of memory. The first two lines tell you there is some memory available and the process can use two processors. The last line shows that the processors have little work at that moment.

1. Ask the developer where the application saves reports. Suppose the path is **/data/reports**.
2. Run **df -h /data/reports** to check the file system that holds that exact folder. Look for the row mounted on **/data**.
3. Read the application error. **No space left on device** together with zero available space points to a storage problem.
4. Tell the storage owner which file system is full. Ask them to expand it or move approved old reports. Keep customer files intact until the owner approves the change.
5. Repeat the disk check. Ask the developer to save and reopen one test report. Tell the manager whether new reports now save correctly.

If several people report high processor use instead, run **top** and record which process stays busy across several updates. Share the process name and ID with its owner. One busy moment can be normal.

## Quick revision and interview practice

**Short answer.** The kernel manages hardware. The shell reads my commands. A script lets me repeat the same commands later.

**Weak answer.** “Linux is free and fast. I would restart the server.”

**Stronger answer.** “I’d first ask which action failed. If the application can read reports but can’t save them, I’d check the disk that holds the reports. I’d use df for space, free for memory and top for busy processes. I’d ask the storage owner before moving any files. After the fix, I’d check the available space and ask the developer to save and reopen a report.”

### Test yourself

1. What is the difference between Ubuntu and the kernel?
2. A program tries to open a protected file. Which part of the system checks permission?
3. You are in **/home/ubuntu/day6-lab/bundle/test**. Where does **cd ../..** take you?
4. How would you create a file, write one line and check that it was saved?
5. Why can a file appear last in **ls -ltr** even if you created it last week?
6. A server reports **nproc = 1**. How can you tell whether the processor is busy?
7. A colleague suggests deleting a directory to fix a memory problem. What would you check first?

### Answers

1. Ubuntu packages the Linux kernel with libraries and tools. The kernel manages access to hardware.
2. The kernel checks the request using the process’s permissions.
3. First you reach bundle. The second step takes you to **/home/ubuntu/day6-lab**.
4. Run **vi notes.txt**, press **i**, type the line, press **Esc**, type **:wq** and press Enter. Check the result with **cat notes.txt**.
5. Someone may have edited it today. The list uses modification time.
6. Use top. One available processor can be idle or busy.
7. Check available memory with free and disk space with df. Deleting stored files can free disk space. It usually won’t solve a running program’s high memory use.

## Concept map

User request → application process → library and system call → kernel → hardware. When the request fails, the engineer opens a shell, checks the relevant resource, shares the evidence with its owner and repeats the user’s action after the fix.

**Next in the playlist:** Shell Scripting for DevOps, position 9. Practise these commands individually before combining them into a script.
