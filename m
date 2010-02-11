From: "MacCana, Mike" <mike.maccana@credit-suisse.com>
Subject: Possible man numactl error?
Date: Thu, 11 Feb 2010 14:26:14 -0000
Message-ID: <5608FA8A997F1A46B7E985494F8478DD079309DA@ELON17P32003A.csfb.cs-group.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
Content-class: urn:content-classes:message
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: linux-numa@vger.kernel.org

Hi NUMA folks,
 
I've spotted what appears to be an inconsistency between man numactl and
/proc & /sys.
 
       --physcpubind=cpus, -C cpus
              Only  execute  process  on cpus.  This accepts physical
cpu numbers as shown in the processor fields of /proc/cpuinfo.
 
However the processor field of /proc/cpuinfo refers to logical
processors (ie, run queues), not physical ones. Eg:
 
$ grep processor /proc/cpuinfo 
processor       : 0
processor       : 1
... 
Compared to:

$ cat /sys/devices/system/cpu/cpu0/topology/physical_package_id 
0

$ cat /sys/devices/system/cpu/cpu1/topology/physical_package_id 
0

I.e., CPUs 0 and 1 are clearly on the same physical package. 

Futhermore, physical CPU numbers are shown with the string 'physical id'
not 'processor' in /proc/cpuinfo. 
 
Is the numactl man page incorrect, or am I missing something? Does -C
work on physical CPUs but just have bad documentation, or does it mean
logical CPUs per the documentation?
 
Thanks,
 
Mike

=============================================================================== 
 Please access the attached hyperlink for an important electronic communications disclaimer: 
 http://www.credit-suisse.com/legal/en/disclaimer_email_ib.html 
 =============================================================================== 
 
