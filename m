From: Andi Kleen <andi@firstfloor.org>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Fri, 29 May 2009 20:26:49 +0200
Message-ID: <20090529182649.GZ1065@one.firstfloor.org>
References: <200905290230.16306.max@laiers.net> <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net> <alpine.DEB.1.10.0905290951340.17436@gentwo.org> <20090529150157.GT1065@one.firstfloor.org> <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org> <20090529163634.GW1065@one.firstfloor.org> <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Max Laier <max@laiers.net>
Cc: Andi Kleen <andi@firstfloor.org>, Christoph Lameter <cl@linux-foundation.org>, linux-numa@vger.kernel.org, David Rientjes <rientjes@google.com>

> No, the test module is fine.  The exact same call in the KVM allocation
> routine, however, does not work.  Again, please see my initial post.

Sorry I don't have time to reverse engineer/debug your patches.

If you can't state the problem clearly there's probably no way
other people can help you on the mailing list.

-Andi

-- 
ak@linux.intel.com -- Speaking for myself only.
