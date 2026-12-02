# MachineCodeSamples
A collection of listings of machine code samples.

# How To Build
> Note: At the time of writing, in order to run unsigned
> executables on Windows, you may need to disable certain security
> settings (particularly Smart App Control) or find another
> workaround. I briefly investigated if there was an easy way to
> self-sign, but I wasn't able to find one. I'm still convinced
> there is, but I didn't want to spend more time on it.
> Disabling security features is generally a bad idea so please do
> so at your own risk and be careful.

So the idea is that you shouldn't need to install anything on
Windows to run these. 

From cmd.exe:
```
cd aomc
findstr /v /b /c:";" day1.hex > out.txt &&  certutil -f -decodehex out.txt day1.exe 
day1.exe
echo %errorlevel%
```
This example assumes you have your cmd.exe shell in the repo root.
It then changes into the `aomc` dir. The `findstr` command will
filter out lines that do not begin with `;` into out.txt. The
`certutil` command will process the out.txt file by converting
from ASCII characters into the bytes they represent. For instance
`A0` will map to the 8 bit integer 10100000. After that, you can
run the program by just typing the name of the exe. After the
program runs, you can inspect the result by echoing the errorlevel
variable which is the 32 bit integer returned from the entry point
of the program.
