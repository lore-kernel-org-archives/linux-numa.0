From: Andi Kleen <andi@firstfloor.org>
Subject: Re: time for libnuma/numactl 2.0.4 release?
Date: Wed, 23 Jun 2010 17:36:35 +0200
Message-ID: <20100623153635.GB15787@basil.fritz.box>
References: <E1ORP0s-0006LH-Lu@eag09.americas.sgi.com>
 <1277296517.4593.153.camel@useless.americas.hpqcorp.net>
 <20100623152621.GA26583@sgi.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20100623152621.GA26583@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Cliff Wickman <cpw@sgi.com>
Cc: Lee Schermerhorn <Lee.Schermerhorn@hp.com>, linux-numa@vger.kernel.org

I agree it would be a good time for a bug fix release.
> 
> I have these:
> - Fix numactl for a machine with sparse cpu ids (Anton Blanchard)
>   [PATCH] libnuma: Fix issue with numactl --hardware on sparse cpumaps
> - Fix makefile to remove move_pages on make clean (Andi)
>   [PATCH] Fix make clean for tests in numactl-2.0.4-rc1
> - Fix numa_node_to_cpus() (Sharyathi Nagesh)
>   Subject: Fix to numa_node_to_cpus_v2
> - Rename 'thread' to 'task' (L.S.)
>   [PATCH] Fix libnuma numa_num_{task vs thread}_{cpu|node}s() naming discrepancy
> - Remove other trailing spaces (Cliff)
> 
> But not Jan Beulich's recent patches.  I don't see them in my linux-numa
> mailbox.   Did I lose them?!

I saw them. Maybe you got unsubscribed for some reason?

-Andi
-- 
ak@linux.intel.com -- Speaking for myself only.
