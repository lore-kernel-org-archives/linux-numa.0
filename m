From: Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2 0/2] Update sched_domains_numa_masks when new cpus
 are onlined.
Date: Tue, 02 Oct 2012 13:33:14 +0200
Message-ID: <1349177594.7780.25.camel@twins>
References: <1348578751-16904-1-git-send-email-tangchen@cn.fujitsu.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <1348578751-16904-1-git-send-email-tangchen@cn.fujitsu.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Tang Chen <tangchen@cn.fujitsu.com>
Cc: srivatsa.bhat@linux.vnet.ibm.com, mingo@kernel.org, tglx@linutronix.de, linux-kernel@vger.kernel.org, x86@kernel.org, linux-numa@vger.kernel.org

On Tue, 2012-09-25 at 21:12 +0800, Tang Chen wrote:

> Tang Chen (2):
>   Ensure sched_domains_numa_levels safe in other functions.
>   Update sched_domains_numa_masks when new cpus are onlined.
> 
>  kernel/sched/core.c |   69 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 69 insertions(+)

Thanks!
