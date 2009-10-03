From: "KAMEZAWA Hiroyuki" <kamezawa.hiroyu@jp.fujitsu.com>
Subject: Re: [patch] nodemask: make NODEMASK_ALLOC more general
Date: Sat, 3 Oct 2009 10:03:30 +0900 (JST)
Message-ID: <e5304c673c74c5e3bebaf6985a7ad8fa.squirrel@webmail-b.css.fujitsu.com>
References: <20091001165721.32248.14861.sendpatchset@localhost.localdomain>
    <20091001165832.32248.32725.sendpatchset@localhost.localdomain>
    <alpine.DEB.1.00.0910021511030.18180@chino.kir.corp.google.com>
    <alpine.DEB.1.10.0910021839470.11884@gentwo.org>
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <alpine.DEB.1.10.0910021839470.11884@gentwo.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Christoph Lameter <cl@linux-foundation.org>
Cc: David Rientjes <rientjes@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com, Lee Schermerhorn <lee.schermerhorn@hp.com>, KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>

Christoph Lameter wrote:
> On Fri, 2 Oct 2009, David Rientjes wrote:
>
>> NODEMASK_ALLOC(x, m) assumes x is a type of struct, which is
>> unnecessary.
>> It's perfectly reasonable to use this macro to allocate a nodemask_t,
>> which is anonymous, either dynamically or on the stack depending on
>> NODES_SHIFT.
>
> There is currently only one user of NODEMASK_ALLOC which is
> NODEMASK_SCRATCH.
>
yes.

> Can we generalize the functionality here? The macro is basically choosing
> between a slab allocation or a stack allocation depending on the
> configured system size.
>
> NUMA_COND__ALLOC(<type>, <min numa nodes for not using stack>,
> <variablename>)
>
> or so?
>
sounds reasonable.

It seems cpumask has ifdef CONFIG_CPUMASK_OFFSTACK

> Its likely that one way want to allocate other structures on the stack
> that may get too big if large systems need to be supported.
>

maybe using the same style as cpumask will be reasonable.

Thanks,
-Kame


