From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH] Do not use cpu_to_node() to find an offlined cpu's
 node.
Date: Tue, 9 Oct 2012 13:00:46 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.1210091254220.30555@chino.kir.corp.google.com>
References: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com> <alpine.DEB.2.00.1210082308230.360@chino.kir.corp.google.com> <5073E18A.2090203@cn.fujitsu.com> <5073E2BF.9050306@cn.fujitsu.com> <alpine.DEB.2.00.1210090259250.24261@chino.kir.corp.google.com>
 <5073FAD1.1000403@cn.fujitsu.com>
Mime-Version: 1.0
Return-path: <linux-kernel-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:x-x-sender:to:cc:subject:in-reply-to:message-id
         :references:user-agent:mime-version:content-type;
        bh=/STsjDHlZOY8XuODKdlm7+2SBGMFs7IUQ7CVPDRRj2k=;
        b=HRnwomtntzSOtcPB1mlHzbwrKV9/5m2HY4EEMgY6IvG9vYYDoFWRrpySPmQp937WfS
         rbhYJIJNpgWNm6YBlpOCdOwi6D4tYRaSd0Z3+8sC667+9rqqID5gI0kNp4oEWYc2FD6N
         7fC4ixmEbJhCrKJEzTt4k7AMgOkjyD8iWzxYkTMJeHsxWj002jA4B9WOPyky7Cz7H7mq
         HzBam3nj8Ndpq8zKcSH9AeHYLtZ4Z4WqCBGoBXFUa482U+u0E+2/+pYf53qNW4X2Ri1+
         8GGDVHe4FurY2m+64ctVQuuqKWDgYzVnhg8MK0x6LDKXdAiKhNt8zzZzoW00mwEmsNmh
         SYcA==
In-Reply-To: <5073FAD1.1000403@cn.fujitsu.com>
Sender: linux-kernel-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Wen Congyang <wency@cn.fujitsu.com>
Cc: Tang Chen <tangchen@cn.fujitsu.com>, Andrew Morton <akpm@linux-foundation.org>, mingo@redhat.com, peterz@infradead.org, miaox@cn.fujitsu.com, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org

On Tue, 9 Oct 2012, Wen Congyang wrote:

> I clear cpu-to-node mapping when the cpu is hotremoved. If the cpu is onlined,
> it will be offlined before clearing cpu-to-node mapping.
> 
> Here is the code in driver/acpi/processor_driver.c:
> =============
> static int acpi_processor_handle_eject(struct acpi_processor *pr)
> {
> 	if (cpu_online(pr->id))
> 		cpu_down(pr->id);      <========== cpu is offlined here.
> 
> 	arch_unregister_cpu(pr->id);
> 	acpi_unmap_lsapic(pr->id);     <========== I clear the mapping here.
> 	return (0);
> }
> =============
> 
> The real problem is that: we don't migrate this task to another cpu when
> the cpu is offlined. I guess this task is not in running state, and it
> is not in the cpu's runqueue.
> 

ACPI is not the only way to offline a cpu, this all needs to be 
standardized throughout the kernel for each arch so that generic code like 
sched can use cpu_to_node() in a CPU_DYING callback.  The only way to do 
that is by having arch callbacks to set cpu-to-node to NUMA_NO_NODE only 
at CPU_DEAD.

> This patch is try to fix a bug: the kernel will be panicked after removing a
> node.
> 

That's much more subtle than having a NULL pointer dereference like Tang 
reports during migration.
