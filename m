From: Christoph Lameter <cl@linux-foundation.org>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Fri, 29 May 2009 09:54:06 -0400 (EDT)
Message-ID: <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
References: <200905290230.16306.max@laiers.net> <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <200905290309.33194.max@laiers.net>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Max Laier <max@laiers.net>
Cc: linux-numa@vger.kernel.org, David Rientjes <rientjes@google.com>

On Fri, 29 May 2009, Max Laier wrote:

> Same result.  "numa_hit" in node 7 increases, while "nr_free_pages" stays
> the same.  Anything else you'd want me to watch out for?

That looks like a bug in fake numa.


