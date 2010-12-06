From: Christos Margiolas <chrmargiolas@googlemail.com>
Subject: Re: migrate already accessed memory allocations.
Date: Mon, 6 Dec 2010 01:42:06 +0100
Message-ID: <AANLkTinGM6ygh2qqNGVyOyFfAA1HBzDhsirt-Mw2vapb@mail.gmail.com>
References: <AANLkTinc3rAPFGWbutcYCi667z+gg47X01yKKDZWJfqT@mail.gmail.com>
	<20101205235137.GF7668@basil.fritz.box>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=gamma;
        h=domainkey-signature:mime-version:received:received:in-reply-to
         :references:date:message-id:subject:from:to:cc:content-type;
        bh=QM9KInGO+Q2w0P8iY+nCN6GHWDBH1X1tGbITlcZjDwE=;
        b=sr6B3udDy9tEP49m5XOkBYZMasvmctQS5hS3VzjGAZv7BnQjJgRRixodmuTVjBvIKM
         BkL7t39Yw8kdOISt4ME9XDwvOgbaZlMSLVKrUOMz+zZVLr3wkr30F65/xg6AjTgUgbhi
         tS8Q4nWihWFEQsDtYp3QIyCerqQRIH+qy4eew=
In-Reply-To: <20101205235137.GF7668@basil.fritz.box>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Andi Kleen <andi@firstfloor.org>
Cc: linux-numa@vger.kernel.org

This is actually for migrating all the allocations of a node. If I
want to migrate only some pages and not all?
This is actually my problem.

Christos

On Mon, Dec 6, 2010 at 12:51 AM, Andi Kleen <andi@firstfloor.org> wrote:
> On Mon, Dec 06, 2010 at 12:37:32AM +0100, Christos Margiolas wrote:
>> Hello,
>>
>> How can I move already allocated and accessed memory to a different
>> node? I know how to do it, if the memory pages are not faulted, but in
>> my code I want to transfer enough megabytes of data to an other node
>> for processing them locally.
>
> With migrate_pages()
>
> -Andi
>
> --
> ak@linux.intel.com -- Speaking for myself only.
>
