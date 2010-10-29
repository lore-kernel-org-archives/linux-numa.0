From: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Subject: Re: NUMA page allocation from next Node
Date: Fri, 29 Oct 2010 07:35:35 +0530
Message-ID: <AANLkTik3OZf9TM6iS5520GBqxGucVZ39OQKRZYQPhe04@mail.gmail.com>
References: <AANLkTik9wVDCYNqspr_LnoYGbbsfArRbH8upzsu650fC@mail.gmail.com> <20101027213652.GA12345@sgi.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:received:mime-version:received:in-reply-to
         :references:from:date:message-id:subject:to:content-type
         :content-transfer-encoding;
        bh=od3SsLBn2IlfSXjnPRe/vTmuy7LpAMB1yjJrSptjV00=;
        b=G8SG4p3urLjh/fj7U6eFX+5BPmCGclqvfYRttbYjhRcA6voFBjKcukpvxlFBAak5EZ
         0wxBIm5SN3/bqtJfr+1nFVAHzqU9BPV8BESkh9Tg57VKBqoyAbSLXmRJKKHN0tlgchJM
         A50r2l58jXtXGjynoDoSpjKDWQ+OIXn+p2tdo=
In-Reply-To: <20101027213652.GA12345@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Cliff Wickman <cpw@sgi.com>

=46inally I could isolate the issue further.
I tried following kernels and hardware.
Issue is visible only with IBM + SLES 11.

1. SLES 11 + IBM HW --> Issue is Visible
2. SLES 11 + HP, Sun HW --> Issue is not Visible
2. 2.6.32 Vanilla + Any HW --> Issue is not Visible
3. 2.6.36 Vanilla + Any HW --> Issue is not Visible

HP has same hardware as IBM. Both Nehalem. Sun is bit old Opteron.

Any thoughts ?
__
Tharindu R Bamunuarachchi.




On Thu, Oct 28, 2010 at 3:06 AM, Cliff Wickman <cpw@sgi.com> wrote:
> Hi Tharindu,
>
> On Tue, Oct 26, 2010 at 09:57:53PM +0530, Tharindu Rukshan Bamunuarac=
hchi wrote:
>> Dear All,
>>
>> Today, we experienced abnormal memory allocation behavior.
>> I do not know whether this is the expected behavior or due to miscon=
figuration.
>>
>> I have two node NUMA system and 100G TMPFS mount.
>>
>> 1. When "dd" running freely (without CPU affinity) all memory pages
>> were allocated from NODE 0 and then from NODE 1.
>>
>> 2. When "dd" running bound (using taskset) to CPU core in NODE 1 ...=
=2E
>> =C2=A0 =C2=A0 All memory pages were started to be allocated from NOD=
E 1.
>> =C2=A0 =C2=A0 BUT machine stopped responding after exhausting NODE 1=
=2E
>> =C2=A0 =C2=A0 No memory pages were started to be allocated from NODE=
 0.
>>
>> Why "dd" cannot allocate memory from NODE 0 when it is running bound
>> to NODE 1 CPU core ?
>>
>> Please help.
>> I am using SLES 11 with 2.6.27 kernel.
>
> I'm no expert on the taskset command, but from what I can see, it
> just uses sched_setaffinity() to set cpu affinity. =C2=A0I don't see =
any
> set_mempolicy calls to affect memory affinity. =C2=A0So I see no reas=
on
> for restricting memory allocation.
> You're not using some other placement mechanism in conjunction with
> taskset, are you? =C2=A0A cpuset for example?
>
> -Cliff
> --
> Cliff Wickman
> SGI
> cpw@sgi.com
> (651) 683-3824
>
