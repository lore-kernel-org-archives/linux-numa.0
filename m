From: Andi Kleen <andi@firstfloor.org>
Subject: Re: [PATCH/RFC 0/14] Shared Policy Overview
Date: Thu, 11 Nov 2010 20:54:11 +0100
Message-ID: <20101111195411.GK18718@basil.fritz.box>
References: <20101111191147.12370.66074.sendpatchset@zaphod.localdomain>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <20101111191147.12370.66074.sendpatchset@zaphod.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <lee.schermerhorn@hp.com>
Cc: linux-numa@vger.kernel.org, akpm@linux-foundation.org, Mel Gorman <mel@csn.ul.ie>, cl@linux-foundation.org, Nick Piggin <npiggin@kernel.dk>, Hugh Dickins <hughd@google.com>, KOSAKI Motohiro <kosaki.motohiro@jp.fujitsu.com>, andi@firstfloor.org, David Rientjes <rientjes@google.com>, Avi Kivity <avi@redhat.com>, Andrea Arcangeli <aarcange@redhat.com>

> I'll announce this series and the automatic/lazy migration series
> to follow on lkml, linux-mm, ...  However, I'll limit the actual
> posting to linux-numa to avoid spamming the other lists.

Thanks for posting Lee. Yes I think the patchkit is 
very interesting. 

Quick comment on the list: I think linux-mm is better as the main 
list where all the MM hackers are; linux-numa is really mostly about 
the user space code.

-Andi
