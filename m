From: Chia-Hung Lin <ch1028.lin@gmail.com>
Subject: Re: a question about the numa information on my machine
Date: Tue, 19 Jul 2011 11:01:08 +0800
Message-ID: <CAA9MpSQnPdx76ZjO4Kgdyg84FEFM3c60TY=C9ajrMKTbkRZ5gA@mail.gmail.com>
References: <BANLkTik9Dxx5-9N1XD8fMA6gvkNpzidTtA@mail.gmail.com>
	<BANLkTim7ViQQfwddQGKzxy5ibm2SUxW2MQ@mail.gmail.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=mime-version:in-reply-to:references:date:message-id:subject:from:to
         :content-type:content-transfer-encoding;
        bh=DhRwqFK3GOE4K/mnTBWp8QYamjAJCP78a4s+L6Av8lo=;
        b=Tw/1T1JaZ+OQ2zmM5YtW7idfcaU7V58kzJuODW2L2VofEH8Fmy4aTegWIMoK1dZFAt
         iuDJti6JTqpOSbzCSmZTBTeXYVmus0leSvEficUL5nw+kDKtC+xFVy+L1nt0gI0n9lCo
         IxjSMmiH9eMyccAES9QCVxf8I/aLz9WHi89Rs=
In-Reply-To: <BANLkTim7ViQQfwddQGKzxy5ibm2SUxW2MQ@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: linux-numa@vger.kernel.org

Hi, all,

   I just identified the problem.
   I use Intel VTune Amplifier for profiling and it asks me to disable
C-States to avoid system hanging.
   Today, I popped up the idea to try to enable it and checked the
numa information again.
   It is o.k.! So, C-States is critical for NUMA in Nehalem Architectur=
e?
   I don't know if it is always the case or just the case on my model.

David

On Wed, Jun 22, 2011 at 2:13 PM, Chia-Hung Lin <ch1028.lin@gmail.com> w=
rote:
> Hi,
>
> =A0 I don't know if this post is appropriately for this board. (If no=
t,
> which forum should I post to?)
>
> =A0 =A0I am wondering if my machine is configured right.
> =A0 =A0My machine equipped with two Intel Xeon =A0E5640 CPUs (each ha=
s 4 cores).
> =A0 =A0The red hat version is Red Hat Enterprise 5.5 and linux kernel=
 is
> 2.6.18-194.el5
> =A0 =A0My question is when I check /sys/devices/system/node, there is=
 only
> one=A0node0 directory.
> =A0 =A0The information displayed by "numactl --show" is
> policy: default
> preferred node: current
> physcpubind: 0 1 2 3 4 5 6 7
> cpubind: 0
> nodebind: 0
> membind: 0
>
> =A0 =A0Why there is only one node instead of two? Is there any thing =
wrong
> with=A0my machine?
> =A0 =A0Also, I found a message in dmesg :
> No NUMA configuration found
> Faking a node at 0000000000000000-0000000318000000
>
> =A0 =A0What should be a NUMA configuration look like?
> =A0 =A0Another thing I think strange is the BIOS setting. Its default=
 is SMP.
> =A0 =A0When I try to change it to NUMA, I can only see one CPU after=A0=
re-booting.
> =A0 =A0Is it normal? (the machine model is Dell T5500)
> =A0 =A0It will be very helpful if you can give me some direction.
>
> =A0 =A0Thanks a lot.
>
> David Lin
>
