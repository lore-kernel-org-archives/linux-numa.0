From: Andi Kleen <andi@firstfloor.org>
Subject: Re: migrate already accessed memory allocations.
Date: Mon, 6 Dec 2010 09:48:20 +0100
Message-ID: <20101206084819.GA22519@basil.fritz.box>
References: <AANLkTinc3rAPFGWbutcYCi667z+gg47X01yKKDZWJfqT@mail.gmail.com>
 <20101205235137.GF7668@basil.fritz.box>
 <AANLkTinGM6ygh2qqNGVyOyFfAA1HBzDhsirt-Mw2vapb@mail.gmail.com>
Mime-Version: 1.0
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <AANLkTinGM6ygh2qqNGVyOyFfAA1HBzDhsirt-Mw2vapb@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
To: Christos Margiolas <chrmargiolas@googlemail.com>
Cc: Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

On Mon, Dec 06, 2010 at 01:42:06AM +0100, Christos Margiolas wrote:
> This is actually for migrating all the allocations of a node. If I
> want to migrate only some pages and not all?
> This is actually my problem.

That's move_pages() in tree, or some out of tree alternatives.

-Andi
