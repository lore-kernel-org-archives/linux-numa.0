From: Cliff Wickman <cpw@sgi.com>
Subject: Re: time for libnuma/numactl 2.0.4 release?
Date: Wed, 23 Jun 2010 10:26:21 -0500
Message-ID: <20100623152621.GA26583@sgi.com>
References: <E1ORP0s-0006LH-Lu@eag09.americas.sgi.com> <1277296517.4593.153.camel@useless.americas.hpqcorp.net>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <1277296517.4593.153.camel@useless.americas.hpqcorp.net>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: linux-numa@vger.kernel.org

On Wed, Jun 23, 2010 at 08:35:17AM -0400, Lee Schermerhorn wrote:
> On Wed, 2010-06-23 at 07:25 -0500, Cliff Wickman wrote:
> > Hi everyone,
> > 
> > The last release of libnuma and numactl was 2.0.3, in June 2009.
> > Since then there have been 5 patches, in the period Aug2009-Apr2010.
> > 
> > Do you have any work in progress? Or objections to declaring a 2.0.4 release?
> 
> Hi, Cliff:
> 
> I have nothing queued.  I think it would be good to push out what you
> have.  Then we can lean on, e.g., Red Hat to pull 2.0.4 fixes into
> RHEL[56] at earliest convenience.  I just checked the RHEL6 libnuma, man
> pages, ... and see that they have a stale get_mempolicy() man page [not
> part of the numactl package, I know] and the libnuma with the
> broken/missing numa_num_{task|thread}_cpus(), ...
> 
> Are you including Jan Beulich's recent patches in your 5 above.  And, I
> did send you patches for the numa_num_*_cpus() fix back around 8apr,
> right?

I have these:
- Fix numactl for a machine with sparse cpu ids (Anton Blanchard)
  [PATCH] libnuma: Fix issue with numactl --hardware on sparse cpumaps
- Fix makefile to remove move_pages on make clean (Andi)
  [PATCH] Fix make clean for tests in numactl-2.0.4-rc1
- Fix numa_node_to_cpus() (Sharyathi Nagesh)
  Subject: Fix to numa_node_to_cpus_v2
- Rename 'thread' to 'task' (L.S.)
  [PATCH] Fix libnuma numa_num_{task vs thread}_{cpu|node}s() naming discrepancy
- Remove other trailing spaces (Cliff)

But not Jan Beulich's recent patches.  I don't see them in my linux-numa
mailbox.   Did I lose them?!

-Cliff
-- 
Cliff Wickman
SGI
cpw@sgi.com
(651) 683-3824
