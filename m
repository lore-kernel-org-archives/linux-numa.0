From: "MacCana, Mike" <mike.maccana@credit-suisse.com>
Subject: RE: Possible man numactl error?
Date: Thu, 11 Feb 2010 14:49:42 -0000
Message-ID: <5608FA8A997F1A46B7E985494F8478DD079309DB@ELON17P32003A.csfb.cs-group.com>
References: <5608FA8A997F1A46B7E985494F8478DD079309DA@ELON17P32003A.csfb.cs-group.com> <20100211144051.GN2777@one.firstfloor.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
Content-class: urn:content-classes:message
In-Reply-To: <20100211144051.GN2777@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

-----Original Message-----
From: Andi Kleen [mailto:andi@firstfloor.org]
Sent: 11 February 2010 14:41
To: MacCana, Mike
Cc: linux-numa@vger.kernel.org
Subject: Re: Possible man numactl error?

>On Thu, Feb 11, 2010 at 02:26:14PM -0000, MacCana, Mike wrote:
>> I've spotted what appears to be an inconsistency between man numactl
>> and /proc & /sys.
>> 
>>        --physcpubind=cpus, -C cpus
>>               Only  execute  process  on cpus.  This accepts physical
>> cpu numbers as shown in the processor fields of /proc/cpuinfo.

>"physical CPU" in this case means CPUs as shown by cpuinfo, not APIC
IDs or package ids or anything like that.
> Perhaps the man page could be clarified (mostly for people who think
too complicated like you :-) and yes perhaps it is better in this age
with all kinds of virtual CPUs

Thanks for the quick reply. I agree, the man page (and the long switch
name) are confusing - I've never heard the term 'physical CPU' to mean
anything other than a CPU die / package. 
 
Mike


=============================================================================== 
 Please access the attached hyperlink for an important electronic communications disclaimer: 
 http://www.credit-suisse.com/legal/en/disclaimer_email_ib.html 
 =============================================================================== 
 
