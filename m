From: Christoph Lameter <cl@linux-foundation.org>
Subject: Re: [PATCH 1/6] Mempolicy: Don't call mpol_set_nodemask() when
 no_context
Date: Mon, 22 Mar 2010 09:40:36 -0500 (CDT)
Message-ID: <alpine.DEB.2.00.1003220939410.15360@router.home>
References: <20100319185933.21430.72039.sendpatchset@localhost.localdomain> <20100319185940.21430.38739.sendpatchset@localhost.localdomain>
Mime-Version: 1.0
Return-path: <owner-linux-mm@kvack.org>
In-Reply-To: <20100319185940.21430.38739.sendpatchset@localhost.localdomain>
Sender: owner-linux-mm@kvack.org
List-Id: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Lee Schermerhorn <lee.schermerhorn@hp.com>
Cc: linux-mm@kvack.org, linux-numa@vger.kernel.org, akpm@linux-foundation.org, Hugh Dickins <hugh.dickins@tiscali.co.uk>, Ravikiran Thirumalai <kiran@scalex86.org>, KOSAKI Motohiro <kosaki.motohiro@jp.fujitsu.com>, David Rientjes <rientjes@google.com>, eric.whitney@hp.com

Just use i instead of mode? Local variables typically have short names.
"mode" sounds like a parameter. But its just style so ignore my comments
if you want.

--
To unsubscribe, send a message with 'unsubscribe linux-mm' in
the body to majordomo@kvack.org.  For more info on Linux MM,
see: http://www.linux-mm.org/ .
Don't email: <a href=mailto:"dont@kvack.org"> email@kvack.org </a>
