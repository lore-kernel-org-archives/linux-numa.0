From: Christoph Lameter <cl@linux-foundation.org>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Wed, 3 Jun 2009 10:04:55 -0400 (EDT)
Message-ID: <alpine.DEB.1.10.0906031003450.15621@gentwo.org>
References: <200905290230.16306.max@laiers.net> <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net> <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
 <20090529150157.GT1065@one.firstfloor.org> <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org> <20090529163634.GW1065@one.firstfloor.org> <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org> <20090529182649.GZ1065@one.firstfloor.org>
 <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org> <alpine.DEB.2.00.0906021549450.8366@chino.kir.corp.google.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <alpine.DEB.2.00.0906021549450.8366@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: David Rientjes <rientjes@google.com>
Cc: Max Laier <max@laiers.net>, Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

On Tue, 2 Jun 2009, David Rientjes wrote:

> I'm assuming that pgalloc_{zone} is being incremented correctly in
> /proc/vmstat if you have CONFIG_VM_EVENT_COUNTERS enabled (and that you're
> using a recent kernel, you never mentioned your version).
>
> Keep in mind the vm stat threshold which will purposefully neglect to
> update ZVCs if it is not reached.

ZVCs will be updated after a second or so. The threshhold is to bound
deviations within the ZVC update interval.


