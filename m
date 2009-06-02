From: Andi Kleen <andi@firstfloor.org>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Tue, 2 Jun 2009 22:13:40 +0200
Message-ID: <20090602201340.GW1065@one.firstfloor.org>
References: <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net> <alpine.DEB.1.10.0905290951340.17436@gentwo.org> <20090529150157.GT1065@one.firstfloor.org> <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org> <20090529163634.GW1065@one.firstfloor.org> <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org> <20090529182649.GZ1065@one.firstfloor.org> <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Max Laier <max@laiers.net>
Cc: Andi Kleen <andi@firstfloor.org>, Christoph Lameter <cl@linux-foundation.org>, linux-numa@vger.kernel.org, David Rientjes <rientjes@google.com>

> I tried to build a test module to recreate the problem, but the test
> module doesn't exhibit the bug.  I assume that is because there is
> something different with the context from which the allocation is
> happening.  I tried to follow the code path of alloc_pages_node() to find
> out what that difference might be, but didn't succeed.  Hence I attached a
> boiled down version of my changes that still demonstrate the problem. 
> It's really a one line change in kvm.

Yes it looks harmless.
> 
> I was hoping that someone with real numa hardware and kvm capabilities
> would be able to test this tiny patch in order to find out if the problem
> lies with the fake numa or indeed the context of the allocation so I could
> focus my efforts on the right target.

One way you could test that yourself would be to fake real NUMA.
As in hardcode a very simple SRAT into drivers/acpi/numa.c that splits
your memory/cores in half. That should be about equivalent to the 
real thing on the Linux level. Originally fake numa was like this too,
but that got changed later.

> Alternatively, I'd also be greatful if anybody had any idea why
> alloc_pages_node() would behave differently in different context and what
> that difference would be.

Maybe someone set a task memory policy? I thought NUMA support for that got
added to KVM qemu at some point.  You can check with stracing qemu
or by dumping the policies of the kvm task.

Actually you specified GFP_THISNODE which should avoid this, but maybe
there is a bug somewhere. Very likely there is in fact from your
description. But I can't see it either from a quick look.

Did you try it without GFP_THISNODE?

-Andi
-- 
ak@linux.intel.com -- Speaking for myself only.
