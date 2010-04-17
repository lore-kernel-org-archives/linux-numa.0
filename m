From: Chetan Loke <generationgnu@yahoo.com>
Subject: Re: Memory policy question for NUMA arch....
Date: Sat, 17 Apr 2010 07:59:36 -0700 (PDT)
Message-ID: <398794.47398.qm@web111920.mail.gq1.yahoo.com>
References: <20100417063523.GC18855@one.firstfloor.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024; t=1271516376; bh=zaBka/rHi6QjhVKdOKZ/KAnB/jOw94C1KdeOZMvIky0=; h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:Cc:In-Reply-To:MIME-Version:Content-Type; b=dk+0UOZVKFEFfWpt4Rj0GJcj4h0SK5M1R8TxmHGWraZFO0JL+gtpeYzPIlkLbHrhtr7XqdCv4HmAPJyFKuhBCjbezRxgEu3/napqOl0ksZyXKADYHuX0SevYBxEjW2BZadr0/um0wOitNycF9zjXljZa1jsejeOpXOVcVJ0EHYg=
In-Reply-To: <20100417063523.GC18855@one.firstfloor.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Cc: rick.sherm@yahoo.com, andi@firstfloor.org, linux-numa@vger.kernel.org, linux-kernel@vger.kernel.org, generationugnu@yahoo.com

Andi,

--- On Sat, 4/17/10, Andi Kleen <andi@firstfloor.org> wrote:

> From: Andi Kleen <andi@firstfloor.org>
> Subject: Re: Memory policy question for NUMA arch....
> To: "Chetan Loke" <generationgnu@yahoo.com>
> Cc: rick.sherm@yahoo.com, andi@firstfloor.org, linux-numa@vger.kernel.org, linux-kernel@vger.kernel.org
> Date: Saturday, April 17, 2010, 6:35 AM
> > I may be wrong but I think
> there's a difference. system-wide run-time default policy is
> M_PREFERRED | M_LOCAL and not Interleaving.
> 
> The policy at early kernel boot time (before mounting root)
> is interleaving.
> 
Yup. 

PS - What do you think about __get_free_policy_pages(..)? Good/bad idea?

> -Andi
> 

thanks
Chetan Loke


      
