From: Andi Kleen <ak@linux.intel.com>
Subject: Re: Where can I get the git tree for linux numa userland tool?
Date: Sun, 1 Jan 2012 22:31:30 -0800
Message-ID: <20120102063130.GA2965@alboin.amr.corp.intel.com>
References: <CAPxxNQnpEyzexU26iQNQgXG8m8COekL1yrme4y21dB0z3m+weg@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <CAPxxNQnpEyzexU26iQNQgXG8m8COekL1yrme4y21dB0z3m+weg@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Ryan Wang <openspace.wang@gmail.com>
Cc: cpw@sgi.com, linux-numa@vger.kernel.org

On Thu, Dec 29, 2011 at 12:46:07PM +0800, Ryan Wang wrote:
> Sorry to trouble you!
> 
> I'm new to linux numa, and I want to reach the git tree
> for the latest code.
> 
> Will you please give me some hits?

numactl is currently not maintained in a official git tree
(I tend to keep a private one for my patches),
but maintained old style with patches only.

The releases and RCs can be downloaded from
http://oss.sgi.com/projects/libnuma/

As for having a git tree: I think it would be a good idea,
but it would be Cliff's choice as he is the maintainer.

-Andi
