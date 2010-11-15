From: Christoph Lameter <cl@linux.com>
Subject: Re: [PATCH/RFC 0/8] numa - Migrate-on-Fault
Date: Mon, 15 Nov 2010 08:13:14 -0600 (CST)
Message-ID: <alpine.DEB.2.00.1011150809030.19175@router.home>
References: <20101111194450.12535.12611.sendpatchset@zaphod.localdomain> <20101114152440.E02E.A69D9226@jp.fujitsu.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20101114152440.E02E.A69D9226@jp.fujitsu.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: KOSAKI Motohiro <kosaki.motohiro@jp.fujitsu.com>
Cc: Lee Schermerhorn <lee.schermerhorn@hp.com>, linux-numa@vger.kernel.org, akpm@linux-foundation.org, Mel Gorman <mel@csn.ul.ie>, Nick Piggin <npiggin@kernel.dk>, Hugh Dickins <hughd@google.com>, andi@firstfloor.org, David Rientjes <rientjes@google.com>, Avi Kivity <avi@redhat.com>, Andrea Arcangeli <aarcange@redhat.com>

On Sun, 14 Nov 2010, KOSAKI Motohiro wrote:

> Nice!

Lets not get overenthused. There has been no conclusive proof that the
overhead introduced by automatic migration schemes is consistently less
than the benefit obtained by moving the data. Quite to the contrary. We
have over a decades worth of research and attempts on this issue and there
was no general improvement to be had that way.

The reason that the manual placement interfaces exist is because there was
no generally beneficial migration scheme available. The manual interfaces
allow the writing of various automatic migrations schemes in user space.

If wecan come up with something that is an improvement then lets go
this way but I am skeptical.
