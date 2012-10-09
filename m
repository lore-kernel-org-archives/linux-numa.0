From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH] Do not use cpu_to_node() to find an offlined cpu's
 node.
Date: Mon, 8 Oct 2012 23:21:37 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.1210082308230.360@chino.kir.corp.google.com>
References: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:x-x-sender:to:cc:subject:in-reply-to:message-id
         :references:user-agent:mime-version:content-type;
        bh=WSy+jCUZayphH8/tRc4qRiHYcHyqheU4VVKDr+VOfmk=;
        b=bgUj0V4QgPh0EnvnRlpaKardnvAUhB6USaEu6lNzDV+O/iFoKqico3X3THLWf7fnTr
         gnQIl8BdrM0hzUqJadgZXs3uMkOoehEgVzhCaPyn/S+6qx/620WNG6oL4OiYvPW2oV41
         sVoK7ucddbXNBZW4EnlXY5S822lt82CgoVfoJA21Cb+Z5thbjWPkvpKryzcfBafdg+sY
         gZpSfAJUGmjdxeK+TB1E/n5Yadp0E3rfGQ4uuL6jEsHhqN2z4+i+IZpolW+of9k2dGEe
         AHiEsCEujQ5HokkX1xBgyur7iKL2PyTs484clsTXV3MYmMW+rl9gZcQeah84t95d2dOg
         6npQ==
In-Reply-To: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Tang Chen <tangchen@cn.fujitsu.com>
Cc: mingo@redhat.com, peterz@infradead.org, miaox@cn.fujitsu.com, wency@cn.fujitsu.com, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org

On Mon, 8 Oct 2012, Tang Chen wrote:

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 66b36ab..e76dce9 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -1263,18 +1263,24 @@ EXPORT_SYMBOL_GPL(kick_process);
>   */
>  static int select_fallback_rq(int cpu, struct task_struct *p)
>  {
> -	const struct cpumask *nodemask = cpumask_of_node(cpu_to_node(cpu));
> +	int nid = cpu_to_node(cpu);
> +	const struct cpumask *nodemask = NULL;
>  	enum { cpuset, possible, fail } state = cpuset;
>  	int dest_cpu;
>  
> -	/* Look for allowed, online CPU in same node. */
> -	for_each_cpu(dest_cpu, nodemask) {
> -		if (!cpu_online(dest_cpu))
> -			continue;
> -		if (!cpu_active(dest_cpu))
> -			continue;
> -		if (cpumask_test_cpu(dest_cpu, tsk_cpus_allowed(p)))
> -			return dest_cpu;
> +	/* If the cpu has been offlined, its nid was set to -1. */
> +	if (nid != -1) {

NUMA_NO_NODE.

Eek, the nid shouldn't be -1 yet, though, for cpu hotplug since this 
should be called at CPU_DYING level and migrate_tasks() still sees a valid 
cpu.

On x86, cpumask_of_node() is always guaranteed to return a valid cpumask 
after boot so presumably this is a problem in some non-x86 arch code and 
isn't actually a sched problem.

> +		nodemask = cpumask_of_node(nid);
> +
> +		/* Look for allowed, online CPU in same node. */
> +		for_each_cpu(dest_cpu, nodemask) {
> +			if (!cpu_online(dest_cpu))
> +				continue;
> +			if (!cpu_active(dest_cpu))
> +				continue;
> +			if (cpumask_test_cpu(dest_cpu, tsk_cpus_allowed(p)))
> +				return dest_cpu;
> +		}
>  	}
>  
>  	for (;;) {
