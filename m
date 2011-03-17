From: snmp snmp <snmp.ml@gmail.com>
Subject: Re: Query
Date: Thu, 17 Mar 2011 14:43:08 +0530
Message-ID: <AANLkTi=_BtDTaO1iMp2zmGTVO69xv-7XJtzV02LZdezF@mail.gmail.com>
References: <AANLkTi=-4cLY1oHDavCMNzcK2uCTaZ3t58XTYeBHyTvU@mail.gmail.com>
	<AANLkTik+c0DvFzkoAzWDXsBSkq4HyHBtA0tuxkLnKu6F@mail.gmail.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:in-reply-to:references:date
         :message-id:subject:from:to:cc:content-type
         :content-transfer-encoding;
        bh=qgvH629vZPu6F5vAi7AYRY6QPTTwUpUrA0BfKQso1O4=;
        b=G5wM2F8nQjGnUVMFTfoXsLewldLFckmM/oyVyXhkoleF4vP4/d2fjx4CemGc3WPwx1
         Ocsnn+uhQ0kmPHvtBBqNGfJaFr5saMVtWlD05PEk1uBG26onrrHV5crXpT7gPUKdBEOP
         bWp16JC15YArP136c0BsGwqeexSo9FGMgpAdg=
In-Reply-To: <AANLkTik+c0DvFzkoAzWDXsBSkq4HyHBtA0tuxkLnKu6F@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: Tharindu Rukshan Bamunuarachchi <btharindu@gmail.com>
Cc: linux-numa@vger.kernel.org

Thanks for replying...
We are implementing it on a 2 core machine so we have two kernels
running...we have made changes in the grub code to load second kernel
image in memory and send start-up Inter Processor Interrupts to second
core and wake it from halted state...second core starts executing
second kernel code..and first kernel starts running on first core
after grub is done with it's operations.

We have made changes in kernel code to initialize different subsystems
on the two kernels. This includes changing the way in which interrupts
 are routed and also changing the listing of PCI devices. We have
reserved memory for both kernels and some memory is shared for
inter-kernel communication.

On Thu, Mar 17, 2011 at 6:41 AM, Tharindu Rukshan Bamunuarachchi
<btharindu@gmail.com> wrote:
> interesting idea ... how do you run multiple kernels in different cor=
es ?
>
> u should hv changed most of kernel code.
> __
> Tharindu "R" Bamunuarachchi.
>
>
>
>
> On Wed, Mar 16, 2011 at 3:06 PM, snmp snmp <snmp.ml@gmail.com> wrote:
>> Hi ,
>> =A0 =A0 Me and my friends are working on a new concept.
>> =A0 =A0 Idea is to run different kernels on different cores in a
>> multicore architecture. Each kernel is performing logically differen=
t
>> tasks. We believe to improve the cache performance and reduce cpu id=
le
>> time. This concept can be applied to filers , graphics processing
>> systems , embedded systems.
>> =A0 =A0 Our implementation is on Intel core 2 duo machine. So far ou=
r
>> implementation includes running two kernels simultaneously (one on
>> each core) , handling hard-disk on one core and ethernet on another
>> core so as to divide the network and disk subsystem.
>>
>> =A0 =A0 But here we are unable to measure the performance. Can u ple=
ase
>> suggest any method to measure the performance in terms of throughput
>> and response time?
>>
>> =A0 =A0 Thank you.
>> --
>> To unsubscribe from this list: send the line "unsubscribe linux-numa=
" in
>> the body of a message to majordomo@vger.kernel.org
>> More majordomo info at =A0http://vger.kernel.org/majordomo-info.html
>>
>
