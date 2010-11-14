From: KOSAKI Motohiro <kosaki.motohiro@jp.fujitsu.com>
Subject: Re: [PATCH/RFC 1/5] numa - migration cache - core implementation
Date: Sun, 14 Nov 2010 15:48:18 +0900 (JST)
Message-ID: <20101114154827.E034.A69D9226@jp.fujitsu.com>
References: <20101111202222.12723.83724.sendpatchset@zaphod.localdomain> <20101114151453.E02B.A69D9226@jp.fujitsu.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20101114151453.E02B.A69D9226@jp.fujitsu.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Cc: kosaki.motohiro@jp.fujitsu.com, Lee Schermerhorn <lee.schermerhorn@hp.com>, linux-numa@vger.kernel.org, akpm@linux-foundation.org, Mel Gorman <mel@csn.ul.ie>, cl@linux-foundation.org, Nick Piggin <npiggin@kernel.dk>, Hugh Dickins <hughd@google.com>, andi@firstfloor.org, David Rientjes <rientjes@google.com>, Marcelo Tosatti <mtosatti@redhat.com>, Avi Kivity <avi@redhat.com>, Andrea Arcangeli <aarcange@redhat.com>

> > Migration Cache  1/4 - Core Implementation
> > 
> > At the Linux Plumber's conference, Andi Kleen encouraged me again
> > to resubmit my automatic page migration patches because he thinks
> > they will be useful for virtualization.  Later, in the Virtualization
> > mini-conf, the subject came up during a presentation about adding
> > NUMA awareness to qemu/kvm.  After the presentation, I discussed
> > these series with Andrea Arcangeli and he also encouraged me to
> > post them.  My position within HP has changed such that I'm not
> > sure how much time I'll have to spend on this area nor whether I'll
> > have access to the larger NUMA platforms on which to test the
> > patches thoroughly.  However, here is the last of 4 series that
> > comprise my shared policy enhancements and lazy/auto-migration
> > enhancement.
> > 
> > I have rebased the patches against a recent mmotm tree.  This
> > rebase built cleanly, booted and passed a few ad hoc tests on
> > x86_64.  I've made a pass over the patch descriptions to update
> > them.  If there is sufficient interest in merging this, I'll
> > do what I can to assist in the completion and testing of the
> > series.
> 
> Please make [0/5] and describe why do we need migration cache and
> it bring which benefit.
> 
> For swapless machine? If so, can you please describe why compcache
> (ram based swap) doesn't fit your case.

Sorry, I've found resended one.


