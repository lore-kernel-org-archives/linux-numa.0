From: Chetan Loke <generationgnu@yahoo.com>
Subject: RE: Memory policy question for NUMA arch....
Date: Tue, 20 Apr 2010 13:34:10 -0700 (PDT)
Message-ID: <301842.27948.qm@web111913.mail.gq1.yahoo.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024; t=1271795650; bh=C7anTCwuvJs4ysoVaMYc2g9sfgIWURbjSaDwLOESBHA=; h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding; b=Pcj3fD582U/hsvr9n7vKJ2+xvQwuCcZO8m76O8D5+05J+aU4rx5zzaCXEBmfoGOmwyoYHhV5qEjrkJpYbyfBgUxFfvGOwhzYNnNDEqqjJmwvyFG1tEgNZzBxEOptcAr3BUtvSEAk5SjVijwtm6ZkoAp8fYqSqkr9XZUqGYaN/II=
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: rick.sherm@yahoo.com, andi@firstfloor.org, linux-numa@vger.kernel.org, linux-kernel@vger.kernel.org

Lee,

--- On Mon, 4/19/10, Lee Schermerhorn <Lee.Schermerhorn@hp.com> wrote:
> You should never change the system default once the system
> is up and
> running.
>=20

Not sure what I was thinking.Agreed, we should leave the default-policy=
 alone.

> Still not clear on what your requirements are=20

Thanks for pointing me to the other post. I might have a similar proble=
m.I've a nehalem box.

1) Drivers supports MSI-X.
=A0 1.1) Drivers at load time allocate a chunk of DMA'able memory.
=A0=A0=A0
2) Sometime later, after the OS boots, I need to load my apps.

3) Now, the apps and the drivers communicate via a mmap'd region.

I need a deterministic way of allocating memory depending on my needs(i=
nterleave or localalloc).So I can't be at the mercy of either 'current'=
 or 'global-policy' or anyone else.Also, why reference 'current' to beg=
in with? And everytime I reference 'current' from within my driver, cur=
rent points to 'work_for_cpu' kthread. So that clearly doesn't help.

> A device-centric interface--e.g.,
> 'get_free_pages_dev()'--could get the
> device/bus node affinity via dev_to_node() and then do the
> allocation/conversion.=A0=A0=A0I think this is
> close to what you're suggesting
> above. See dma_generic_alloc_coherent() [in
> arch/x86/kernel/pci-dma.c]
> for an example of a wrapper that does the device affinity
> lookup and
> allocation in one function.
>=20

> Of course, you could just do this in your driver, as well.
>=20
Very helpful thanks.I will mimic 'dma_generic_alloc_coherent' in my dri=
ver when I need local-node memory.


> > Also, is there a way to configure irqbalance and ask
> it to leave these
> > guys alone? Like a config file that says - leave
> these
> > irqs/pci-devices alone.For now I've shut down
> irqbalance.
>=20
> You can set the environment variable
> IRQBALANCE_BANNED_INTERRUPTS--when
> starting irqbalance--to list of interrupts that irqbalance
> should ignore
> if you're using a version that supports that.=A0 Check
> the init script
> that starts irqbalance on your distro of choice.
>=20
aaaah...mine is old and I could see IRQBALANCE_BANNED_CPUS and not _INT=
ERRUPTS.I will upgrade it.

> Regards,
> Lee

Thanks
Chetan Loke



     =20
