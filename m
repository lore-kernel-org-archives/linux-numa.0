From: Christoph Lameter <cl@linux-foundation.org>
Subject: Re: [patch] mm: clear node in N_HIGH_MEMORY and stop kswapd when
 all memory is offlined
Date: Wed, 7 Oct 2009 10:25:13 -0400 (EDT)
Message-ID: <alpine.DEB.1.10.0910071024390.5671@gentwo.org>
References: <20091006031739.22576.5248.sendpatchset@localhost.localdomain> <20091006031924.22576.35018.sendpatchset@localhost.localdomain> <alpine.DEB.1.00.0910070043140.16136@chino.kir.corp.google.com>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
In-Reply-To: <alpine.DEB.1.00.0910070043140.16136@chino.kir.corp.google.com>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: David Rientjes <rientjes@google.com>
Cc: Lee Schermerhorn <lee.schermerhorn@hp.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-numa@vger.kernel.org, Mel Gorman <mel@csn.ul.ie>, Randy Dunlap <randy.dunlap@oracle.com>, Nishanth Aravamudan <nacc@us.ibm.com>, Adam Litke <agl@us.ibm.com>, Andy Whitcroft <apw@canonical.com>, eric.whitney@hp.com, Yasunori Goto <y-goto@jp.fujitsu.com>

On Wed, 7 Oct 2009, David Rientjes wrote:

> The following should fix it.  Christoph?

As far as I can see it looks good. Someone verify the kswapd details
please.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
