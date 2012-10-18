From: David Rientjes <rientjes@google.com>
Subject: Re: [PATCH] Do not use cpu_to_node() to find an offlined cpu's
 node.
Date: Wed, 17 Oct 2012 20:29:02 -0700 (PDT)
Message-ID: <alpine.DEB.2.00.1210172027210.32271@chino.kir.corp.google.com>
References: <1349665183-11718-1-git-send-email-tangchen@cn.fujitsu.com> <1349780256.7880.12.camel@twins> <alpine.DEB.2.00.1210091328030.32588@chino.kir.corp.google.com> <1349815676.7880.85.camel@twins> <alpine.DEB.2.00.1210091617260.10143@chino.kir.corp.google.com>
 <1349860216.7880.105.camel@twins> <alpine.DEB.2.00.1210101324000.28583@chino.kir.corp.google.com> <20121010133709.7eaefcdb.akpm@linux-foundation.org> <alpine.DEB.2.00.1210101351050.31237@chino.kir.corp.google.com> <alpine.DEB.2.00.1210171749150.20813@chino.kir.corp.google.com>
 <507F6EB3.7030705@cn.fujitsu.com>
Mime-Version: 1.0
Return-path: <linux-kernel-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20120113;
        h=date:from:x-x-sender:to:cc:subject:in-reply-to:message-id
         :references:user-agent:mime-version:content-type;
        bh=hsK2xJiRlWBwOnFLfRrpzfYTEuScMmztGReAtVmwURQ=;
        b=XVHlH2w90SK8WDseQhbTYcCKm/RhuDuxHkX0rjPcQX4OahvT5k7kbVt3uyt4ARilIp
         0VCgN1SFtB6w3gNjF307cfuVxR+7tJmOVXzymmmorOVdSNA+Sbl9UFpwkQkVZkMeMJKZ
         p07mlRdaLXHLxZ2n4VTlzHGMTFLM2dWqujkwtk7sLC7MvPtwWC+AQXKqLojIYbftWW1y
         kE7OZhBK0h6NERt5+rwRyj5QwwMbsFyXQHbwZUFthKtOGe+aFnERzAfN9bx/94/utly5
         wfi+GhNS8dsrO67godTZHgz2LRlMQ8cWhWNgK+rkNdRN8Tzs3Na5aWFYQJeMHkMmLlLv
         nwDA==
In-Reply-To: <507F6EB3.7030705@cn.fujitsu.com>
Sender: linux-kernel-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: TEXT/PLAIN; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Tang Chen <tangchen@cn.fujitsu.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, miaox@cn.fujitsu.com, wency@cn.fujitsu.com, linux-kernel@vger.kernel.org, linux-numa@vger.kernel.org

On Thu, 18 Oct 2012, Tang Chen wrote:

> We are working on this problem. Since it is complicated, it really
> takes us some time. Sorry for the delay. :)
> 
> Actually, we intend to clear cpu-to-node mappings when a whole node is
> removed. But the node hot-plug code is still under development, so I
> think Wen will send a fix patch soon. :)
> 

Ok, thanks for the update.  I agree that we should be clearing the mapping 
at node hot-remove since any cpu that would subsequently get onlined and 
assume one of the previous cpu's ids is not guaranteed to have the same 
affinity.

I'm just really hoping that we don't touch the acpi code and that we can 
remove both cpu_hotplug-unmap-cpu2node-when-the-cpu-is-hotremoved.patch 
and cpu_hotplug-unmap-cpu2node-when-the-cpu-is-hotremoved-fix.patch from 
-mm.

Thanks again!
