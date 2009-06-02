From: David Rientjes <rientjes@google.com>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Tue, 2 Jun 2009 15:59:05 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.0906021549450.8366@chino.kir.corp.google.com>
References: <200905290230.16306.max@laiers.net> <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com> <alpine.DEB.1.10.0905282043390.32466@gentwo.org> <200905290309.33194.max@laiers.net> <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
 <20090529150157.GT1065@one.firstfloor.org> <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org> <20090529163634.GW1065@one.firstfloor.org> <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org> <20090529182649.GZ1065@one.firstfloor.org>
 <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed/relaxed; d=google.com; s=beta;
	t=1243983551; bh=Yn2WVzsh0NYHNS7oh0uDdUm6K2o=;
	h=DomainKey-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type:X-System-Of-Record; b=O26mJ2v3OmUb2YWDtYQENAA2y5Xsjws
	SIklRGVYA0OuA2mjaSpLI0r+TpEQ9YU2pmMrew3ENqKqFynbufF4YoA==
In-Reply-To: <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Max Laier <max@laiers.net>
Cc: Andi Kleen <andi@firstfloor.org>, Christoph Lameter <cl@linux-foundation.org>, linux-numa@vger.kernel.org

On Fri, 29 May 2009, Max Laier wrote:

> I'm trying to replace a call to alloc_page() with alloc_pages_node() in
> order to membind the allocation to a specific node set.  This seemed to
> work - as page_to_nid() returns the selected node.  However, the free
> memory in that node isn't decreasing.
> 

I'm assuming that pgalloc_{zone} is being incremented correctly in 
/proc/vmstat if you have CONFIG_VM_EVENT_COUNTERS enabled (and that you're 
using a recent kernel, you never mentioned your version).

Keep in mind the vm stat threshold which will purposefully neglect to 
update ZVCs if it is not reached.

nr_free_pages in /proc/zoneinfo won't decrease if the allocated page was 
from the pcp and is order 0; check the difference in `count' for the 
allocating cpu's pageset on the target node in the same file.
