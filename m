From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: Re: NUMA page allocation from next Node
Date: Fri, 29 Oct 2010 12:36:47 +0530
Message-ID: <AANLkTikNckdZ=P=-KnNt=tD4md-5pCr0KbK8yd9AzNvU@mail.gmail.com>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com>
 <20101027213652.GA12345@sgi.com> <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
 <AANLkTikDtKc7RdAWJagqCf7T0JKscfe0Hd0ojc8g7yYo@mail.gmail.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:in-reply-to
         :references:from:date:message-id:subject:to:cc:content-type
         :content-transfer-encoding;
        bh=6F4tESXogtaUgTuyMjlt5cgeQddV/UVU0wQU5wOmebM=;
        b=fZJNofW7Tn/bUolnfLx+DwpMM5Hi0RDL2m0AD7UwyTGdhtxCm7629dLHb1tAz1hash
         ZnfmxtY+SKdhEoPJuWuOAn0cnVYqkPrkjF6FoWwmteU6XWHOIfs63zqEyo/1osNTsyIV
         v1RE+yrpUb83z/jcHmIqCyYKCW9gorpsYLzuY=
In-Reply-To: <AANLkTikDtKc7RdAWJagqCf7T0JKscfe0Hd0ojc8g7yYo@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: jiahua@gmail.com
Cc: Cliff Wickman <cpw@sgi.com>, linux-numa@vger.kernel.org

What kind of NUMA setting i should look for ? I gather following config=
 values ?

Speed : Max Performance
LV-DIMM Power : Low Power
Memory Channel Mode : Independent
Socket Interleave : NUMA
Patrol Scrub : Disabled
Demand Scrub : Enable
Turbo Mode : Enabled
Turbo Boost : Traditional
C1 Enahnced Mode : Disabled
Report C2 OS : Disabled
ACPI C-State : C3
VT : Disabled
Cache Data Prefetch : Enabled
Data Reuse : Enabled
QPI Link Speed : Max
AEM PowerCapping : Disabled
__
Tharindu R Bamunuarachchi.




On Fri, Oct 29, 2010 at 9:06 AM, Jiahua <jiahua@gmail.com> wrote:
> Did you check the BIOS NUMA settings?
>
> Jiahua
>
>
> On Thu, Oct 28, 2010 at 7:05 PM, Tharindu Rukshan Bamunuarachchi
> <btharindu@gmail.com> wrote:
>>
>> Finally I could isolate the issue further.
>> I tried following kernels and hardware.
>> Issue is visible only with IBM + SLES 11.
>>
>> 1. SLES 11 + IBM HW --> Issue is Visible
>> 2. SLES 11 + HP, Sun HW --> Issue is not Visible
>> 2. 2.6.32 Vanilla + Any HW --> Issue is not Visible
>> 3. 2.6.36 Vanilla + Any HW --> Issue is not Visible
>>
>> HP has same hardware as IBM. Both Nehalem. Sun is bit old Opteron.
>>
>> Any thoughts ?
>> __
>> Tharindu R Bamunuarachchi.
>>
>>
>>
>>
>> On Thu, Oct 28, 2010 at 3:06 AM, Cliff Wickman <cpw@sgi.com> wrote:
>> > Hi Tharindu,
>> >
>> > On Tue, Oct 26, 2010 at 09:57:53PM +0530, Tharindu Rukshan
>> > Bamunuarachchi wrote:
>> >> Dear All,
>> >>
>> >> Today, we experienced abnormal memory allocation behavior.
>> >> I do not know whether this is the expected behavior or due to
>> >> misconfiguration.
>> >>
>> >> I have two node NUMA system and 100G TMPFS mount.
>> >>
>> >> 1. When "dd" running freely (without CPU affinity) all memory pag=
es
>> >> were allocated from NODE 0 and then from NODE 1.
>> >>
>> >> 2. When "dd" running bound (using taskset) to CPU core in NODE 1 =
=2E...
>> >> =C2=A0 =C2=A0 All memory pages were started to be allocated from =
NODE 1.
>> >> =C2=A0 =C2=A0 BUT machine stopped responding after exhausting NOD=
E 1.
>> >> =C2=A0 =C2=A0 No memory pages were started to be allocated from N=
ODE 0.
>> >>
>> >> Why "dd" cannot allocate memory from NODE 0 when it is running bo=
und
>> >> to NODE 1 CPU core ?
>> >>
>> >> Please help.
>> >> I am using SLES 11 with 2.6.27 kernel.
>> >
>> > I'm no expert on the taskset command, but from what I can see, it
>> > just uses sched_setaffinity() to set cpu affinity. =C2=A0I don't s=
ee any
>> > set_mempolicy calls to affect memory affinity. =C2=A0So I see no r=
eason
>> > for restricting memory allocation.
>> > You're not using some other placement mechanism in conjunction wit=
h
>> > taskset, are you? =C2=A0A cpuset for example?
>> >
>> > -Cliff
>> > --
>> > Cliff Wickman
>> > SGI
>> > cpw@sgi.com
>> > (651) 683-3824
>> >
>> --
>> To unsubscribe from this list: send the line "unsubscribe linux-numa=
" in
>> the body of a message to majordomo@vger.kernel.org
>> More majordomo info at =C2=A0http://vger.kernel.org/majordomo-info.h=
tml
>
>
