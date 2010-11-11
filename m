From: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Subject: Re: [PATCH/RFC 0/14] Shared Policy Overview
Date: Thu, 11 Nov 2010 14:59:34 -0500
Message-ID: <1289505574.34922.46.camel@useless.localdomain>
References: <20101111191147.12370.66074.sendpatchset@zaphod.localdomain>
	 <20101111195411.GK18718@basil.fritz.box>
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20101111195411.GK18718@basil.fritz.box>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org, akpm@linux-foundation.org, Mel Gorman <mel@csn.ul.ie>, cl@linux-foundation.org, Nick Piggin <npiggin@kernel.dk>, Hugh Dickins <hughd@google.com>, KOSAKI Motohiro <kosaki.motohiro@jp.fujitsu.com>, David Rientjes <rientjes@google.com>, Avi Kivity <avi@redhat.com>, Andrea Arcangeli <aarcange@redhat.com>

On Thu, 2010-11-11 at 20:54 +0100, Andi Kleen wrote:
> > I'll announce this series and the automatic/lazy migration series
> > to follow on lkml, linux-mm, ...  However, I'll limit the actual
> > posting to linux-numa to avoid spamming the other lists.
> 
> Thanks for posting Lee. Yes I think the patchkit is 
> very interesting. 
> 
> Quick comment on the list: I think linux-mm is better as the main 
> list where all the MM hackers are; linux-numa is really mostly about 
> the user space code.

Andi:

I will announce the patches there with links to the threads.  If this
moves beyond RFC we can move it to -mm if you like.  I used linux-numa
because I thought that was most appropriate, thinking it more general
than just user space code.

Lee
