From: David Rientjes <rientjes@google.com>
Subject: Re: [patch] nodemask: make NODEMASK_ALLOC more general
Date: Mon, 5 Oct 2009 20:46:12 -0700 (PDT)
Message-ID: <alpine.DEB.1.00.0910052036380.17606@chino.kir.corp.google.com>
References: <20091001165721.32248.14861.sendpatchset@localhost.localdomain> <20091001165832.32248.32725.sendpatchset@localhost.localdomain> <alpine.DEB.1.00.0910021511030.18180@chino.kir.corp.google.com> <alpine.DEB.1.10.0910021839470.11884@gentwo.org>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1254800780; bh=Z9QPZdhIW9W7m+GdJW2LB5PZG1U=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=RWN+rGUnvyLisaXZenRg3RSCieZUQ+x
	F/bmfVdXgtDCwx8uvTtSwO3BFoCdrtx5IuJ/+U6vdxmGKUCHTni0aFA==
In-Reply-To: <alpine.DEB.1.10.0910021839470.11884@gentwo.org>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Christoph Lameter <cl@linux-foundation.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com, Lee Schermerhorn <lee.schermerhorn@hp.com>, KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>

On Fri, 2 Oct 2009, Christoph Lameter wrote:

> > NODEMASK_ALLOC(x, m) assumes x is a type of struct, which is unnecessary.
> > It's perfectly reasonable to use this macro to allocate a nodemask_t,
> > which is anonymous, either dynamically or on the stack depending on
> > NODES_SHIFT.
> 
> There is currently only one user of NODEMASK_ALLOC which is
> NODEMASK_SCRATCH.
> 

That changes with Lee's patchset for mempolicy hugepage allocations and 
freeing, he'll be using it in generic hugetlb code.

> Can we generalize the functionality here? The macro is basically choosing
> between a slab allocation or a stack allocation depending on the
> configured system size.
> 
> NUMA_COND__ALLOC(<type>, <min numa nodes for not using stack>,
> <variablename>)
> 
> or so?
> 

I assume we could, although it would be slightly messy because we'd be 
coding a stack allocation in a macro when comparing the passed value 
against CONFIG_NODES_SHIFT.

> Its likely that one way want to allocate other structures on the stack
> that may get too big if large systems need to be supported.
> 

I don't think we currently have any examples of that other than 
nodemask_t.  We allocate arrays of length MAX_NUMNODES quite often for 
things like node_to_cpumask_map, struct bootnode, etc, but no longer on 
the stack even in NUMA emulation.  I'd be interested to see any 
non-nodemask use cases.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
