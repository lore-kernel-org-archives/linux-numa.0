From: "KAMEZAWA Hiroyuki" <kamezawa.hiroyu@jp.fujitsu.com>
Subject: Re: [patch] nodemask: make NODEMASK_ALLOC more general
Date: Sat, 3 Oct 2009 09:59:28 +0900 (JST)
Message-ID: <e515e3c588c8f44626fa7f87d680fae5.squirrel@webmail-b.css.fujitsu.com>
References: <20091001165721.32248.14861.sendpatchset@localhost.localdomain>
    <20091001165832.32248.32725.sendpatchset@localhost.localdomain>
    <alpine.DEB.1.00.0910021511030.18180@chino.kir.corp.google.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <alpine.DEB.1.00.0910021511030.18180@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: David Rientjes <rientjes@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Mel Gorman <mel@csn.ul.ie>, Christoph Lameter <cl@linux-foundation.org>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com, Lee Schermerhorn <lee.schermerhorn@hp.com>, KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>

David Rientjes wrote:
> NODEMASK_ALLOC(x, m) assumes x is a type of struct, which is unnecessary.
> It's perfectly reasonable to use this macro to allocate a nodemask_t,
> which is anonymous, either dynamically or on the stack depending on
> NODES_SHIFT.
>
> Cc: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>
> Signed-off-by: David Rientjes <rientjes@google.com>
Seems reasonable (my macro was not good)
Acked-by: KAMEZAWA Hiroyuki <kamezawa.hiroyu@jp.fujitsu.com>

BTW...CPUMASK_ALLOC gone away ?
by  #ifdef CONFIG_CPUMASK_OFFSTACK
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=4b805b17382c11a8b1c9bb8053ce9d1dcde0701a

Hm, comment should be updated, at least.

Thanks,
-Kame

> ---
>  include/linux/nodemask.h |   15 ++++++++-------
>  1 files changed, 8 insertions(+), 7 deletions(-)
>
> diff --git a/include/linux/nodemask.h b/include/linux/nodemask.h
> --- a/include/linux/nodemask.h
> +++ b/include/linux/nodemask.h
> @@ -486,14 +486,14 @@ static inline int num_node_state(enum node_states
> state)
>
>  /*
>   * For nodemask scrach area.(See CPUMASK_ALLOC() in cpumask.h)
> + * NODEMASK_ALLOC(x, m) allocates an object of type 'x' with the name
> 'm'.
>   */
> -
>  #if NODES_SHIFT > 8 /* nodemask_t > 64 bytes */
> -#define NODEMASK_ALLOC(x, m) struct x *m = kmalloc(sizeof(*m),
> GFP_KERNEL)
> -#define NODEMASK_FREE(m) kfree(m)
> +#define NODEMASK_ALLOC(x, m)		x *m = kmalloc(sizeof(*m), GFP_KERNEL)
> +#define NODEMASK_FREE(m)		kfree(m)
>  #else
> -#define NODEMASK_ALLOC(x, m) struct x _m, *m = &_m
> -#define NODEMASK_FREE(m)
> +#define NODEMASK_ALLOC(x, m)		x _m, *m = &_m
> +#define NODEMASK_FREE(m)		do {} while (0)
>  #endif
>
>  /* A example struture for using NODEMASK_ALLOC, used in mempolicy. */
> @@ -502,8 +502,9 @@ struct nodemask_scratch {
>  	nodemask_t	mask2;
>  };
>
> -#define NODEMASK_SCRATCH(x) NODEMASK_ALLOC(nodemask_scratch, x)
> -#define NODEMASK_SCRATCH_FREE(x)  NODEMASK_FREE(x)
> +#define NODEMASK_SCRATCH(x)	\
> +		NODEMASK_ALLOC(struct nodemask_scratch, x)
> +#define NODEMASK_SCRATCH_FREE(x)	NODEMASK_FREE(x)
>
>
>  #endif /* __LINUX_NODEMASK_H */
>
> --
> To unsubscribe, send a message with 'unsubscribe linux-mm' in
> the body to majordomo@kvack.org.  For more info on Linux MM,
> see: http://www.linux-mm.org/ .
> Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
>


