From: Andi Kleen <andi@firstfloor.org>
Subject: Re: Possible man numactl error?
Date: Thu, 11 Feb 2010 15:40:51 +0100
Message-ID: <20100211144051.GN2777@one.firstfloor.org>
References: <5608FA8A997F1A46B7E985494F8478DD079309DA@ELON17P32003A.csfb.cs-group.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <5608FA8A997F1A46B7E985494F8478DD079309DA@ELON17P32003A.csfb.cs-group.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: "MacCana, Mike" <mike.maccana@credit-suisse.com>
Cc: linux-numa@vger.kernel.org

On Thu, Feb 11, 2010 at 02:26:14PM -0000, MacCana, Mike wrote:
> I've spotted what appears to be an inconsistency between man numactl and
> /proc & /sys.
>  
>        --physcpubind=cpus, -C cpus
>               Only  execute  process  on cpus.  This accepts physical
> cpu numbers as shown in the processor fields of /proc/cpuinfo.

"physical CPU" in this case means CPUs as shown by cpuinfo,
not APIC IDs or package ids or anything like that. 

> However the processor field of /proc/cpuinfo refers to logical
> processors (ie, run queues), not physical ones. Eg:

I don't think the term 'logical CPU' or 'run queues'
is used anywhere in the kernel for CPU numbers.

Perhaps the man page could be clarified (mostly for people
who think too complicated like you :-) and yes perhaps
it is better in this age with all kinds of virtual CPUs

-Andi
