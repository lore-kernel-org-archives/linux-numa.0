From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH] Do not use cpu_to_node() to find an offlined cpu's
 node.
Date: Tue, 9 Oct 2012 13:36:08 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.1210091328030.32588@chino.kir.corp.google.com>
References: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com> <1349780256.7880.12.camel@twins>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:x-x-sender:to:cc:subject:in-reply-to:message-id
         :references:user-agent:mime-version:content-type;
        bh=ewZJ6+rlVOZ8twy3ZyJ8/TkcxWXNdf0zclcSKgmUFDY=;
        b=YGav6LgRMhax1NV4NejnKQm6h/DXnceZMj1+2aQSsDJglfq4BYjLhGBLYg2c2ZG0Wa
         ke5x4c4aj/frmHf+JbnZK6RcnEYPqAnPn5Ntt7v6WeFTMLSvse9LVtmzl3RBTjFLHGfl
         IkDzdJsFCzcxYCtwBBP6J3zGyN++ogyeNL2SAzAZU8MM/jwNyKXox5ZogpmW+TgvNJXA
         0oiWd/3D2I7NsVP+GJ8q1B9OHpEihqa5yIprPDSbi0Lq5gV8V2vyonK0F4q2r+bXeu0g
         akXlHf9lI9r3ykfyoaGa7usc2vPDjMZ9mzWzq1xNvmxL0YeW415LcLgaW/kFBK5ry8Za
         +Jkg==
In-Reply-To: <1349780256.7880.12.camel@twins>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Peter Zijlstra <peterz@infradead.org>
Cc: Tang Chen <tangchen@cn.fujitsu.com>, mingo@redhat.com, miaox@cn.fujitsu.com, wency@cn.fujitsu.com, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org

On Tue, 9 Oct 2012, Peter Zijlstra wrote:

> On Mon, 2012-10-08 at 10:59 +0800, Tang Chen wrote:
> > If a cpu is offline, its nid will be set to -1, and cpu_to_node(cpu) will
> > return -1. As a result, cpumask_of_node(nid) will return NULL. In this case,
> > find_next_bit() in for_each_cpu will get a NULL pointer and cause panic.
> 
> Hurm,. this is new, right? Who is changing all these semantics without
> auditing the tree and informing all affected people?
> 

I've nacked the patch that did it because I think it should be done from 
the generic cpu hotplug code only at the CPU_DEAD level with a per-arch 
callback to fixup whatever cpu-to-node mappings they maintain since 
processes can reenter the scheduler at CPU_DYING.

The whole issue seems to be because alloc_{fair,rt}_sched_group() does an 
iteration over all possible cpus (not all online cpus) and does 
kzalloc_node() which references a now-offlined node.  Changing it to -1 
makes the slab code fallback to any online node.

What I think we need to do instead of hacking only the acpi code and not 
standardizing this across the kernel is:

 - reset cpu-to-node with a per-arch callback in generic cpu hotplug code 
   at CPU_DEAD, and

 - do an iteration over all possible cpus for node hot-remove ensuring 
   there are no stale references.
