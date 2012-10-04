From: Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2 2/2] Update sched_domains_numa_masks when new cpus
 are onlined.
Date: Thu, 04 Oct 2012 14:30:49 +0200
Message-ID: <1349353849.14388.2.camel@twins>
References: <1348578751-16904-1-git-send-email-tangchen@cn.fujitsu.com>
	 <1348578751-16904-3-git-send-email-tangchen@cn.fujitsu.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-kernel-owner@vger.kernel.org>
In-Reply-To: <1348578751-16904-3-git-send-email-tangchen@cn.fujitsu.com>
Sender: linux-kernel-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="utf-8"
To: Tang Chen <tangchen@cn.fujitsu.com>
Cc: srivatsa.bhat@linux.vnet.ibm.com, mingo@kernel.org, tglx@linutronix.de, linux-kernel@vger.kernel.org, x86@kernel.org, linux-numa@vger.kernel.org, Wen Congyang <wency@cn.fujitsu.com>

On Tue, 2012-09-25 at 21:12 +0800, Tang Chen wrote:
> +static int sched_domains_numa_masks_update(struct notifier_block
> *nfb,
> +                                          unsigned long action,
> +                                          void *hcpu)
> +{
> +       int cpu =3D (int)hcpu;=20

kernel/sched/core.c: In function =E2=80=98sched_domains_numa_masks_upda=
te=E2=80=99:
kernel/sched/core.c:6299:12: warning: cast from pointer to integer of d=
ifferent size [-Wpointer-to-int-cast]

I've changed it to:

	int cpu =3D (long)hcpu;


