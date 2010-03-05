From: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Subject: Re: [PATCH/RFC 0/8] Numa: Use Generic Per-cpu Variables for
 numa_*_id()
Date: Thu, 04 Mar 2010 20:25:59 -0500
Message-ID: <1267752359.29020.260.camel@useless.americas.hpqcorp.net>
References: <20100304170654.10606.32225.sendpatchset@localhost.localdomain>
	 <20100305101912.f0a875df.kamezawa.hiroyu@jp.fujitsu.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-arch-owner@vger.kernel.org>
In-Reply-To: <20100305101912.f0a875df.kamezawa.hiroyu@jp.fujitsu.com>
Sender: linux-arch-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
Cc: linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-numa@vger.kernel.org, Tejun Heo <tj@kernel.org>, Mel Gorman <mel@csn.ul.ie>, Andi Kleen <andi@firstfloor.org>, Christoph Lameter <cl@linux-foundation.org>, Nick Piggin <npiggin@suse.de>, David Rientjes <rientjes@google.com>, akpm@linux-foundation.org, eric.whitney@hp.com

On Fri, 2010-03-05 at 10:19 +0900, KAMEZAWA Hiroyuki wrote:
> On Thu, 04 Mar 2010 12:06:54 -0500
> Lee Schermerhorn <lee.schermerhorn@hp.com> wrote:
> 
> > >nid-04:
> > >
> > >* Isn't #define numa_mem numa_node a bit dangerous?  Someone might use
> > >  numa_mem as a local variable name.  Why not define it as a inline
> > >  function or at least a macro which takes argument.
> > 
> > numa_mem and numa_node are the names of the per cpu variables, referenced
> > by __this_cpu_read().  So, I suppose we can rename them both something like:
> > percpu_numa_*.  Would satisfy your concern?
> > 
> > What do others think?
> > 
> > Currently I've left them as numa_mem and numa_node.
> > 
> 
> Could you add some documentation to Documentation/vm/numa ?
> about
>   numa_node_id()
>   numa_mem_id()
>   topics on memory-less node
>   (cpu-less node)


Hmmm.  Good idea.  I'll see what I can come up with.

Thanks,
Lee

>   
> 
> Recently I see this kind of topics on list but I'm not sure whether
> I catch the issues/changes correctly....
> 
> Thanks,
> -Kame
> 
