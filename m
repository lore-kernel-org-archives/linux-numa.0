From: Andi Kleen <andi@firstfloor.org>
Subject: Re: Build failure on armhf
Date: Wed, 30 Dec 2015 20:45:04 +0100
Message-ID: <20151230194503.GF15533@two.firstfloor.org>
References: <20151212135721.GA18797@debian>
 <CADU+-uBzna7Gv=Oo50=zo-Ti2e6rjeJEEQys2fns5FT8eFw1hw@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <CADU+-uBzna7Gv=Oo50=zo-Ti2e6rjeJEEQys2fns5FT8eFw1hw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Filipe Brandenburger <filbranden@google.com>
Cc: Andreas Enge <andreas@enge.fr>, linux-numa@vger.kernel.org, guix-devel@gnu.org

> What is the problem you are trying to solve?

I guess he wants to build on that platform.

Adding the numbers to syscall.c is also only needed if the necessary
syscall numbers are missing in asm/unistd.h. It really was originally
only for ancient distributions where the headers predate numa support.
So updating that may also help.

If your headers don't have numa support at all it may be also possible
that the platform simply doesn't support NUMA. In that case building
numactl is pointless.

-Andi
