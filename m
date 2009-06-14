From: "Max Laier" <max@laiers.net>
Subject: Re: alloc_pages_node(... GFP_KERNEL | GFP_THISNODE ...) fails
Date: Sun, 14 Jun 2009 06:50:54 +0200
Message-ID: <75b2d8bf69bbf12e0f6a1f7281d2f170.squirrel@mlaier.homeunix.org>
References: <200905290230.16306.max@laiers.net>
    <f568093c0905281743i63e1a24ak681df87bc83826ce@mail.gmail.com>
    <alpine.DEB.1.10.0905282043390.32466@gentwo.org>
    <200905290309.33194.max@laiers.net>
    <alpine.DEB.1.10.0905290951340.17436@gentwo.org>
    <20090529150157.GT1065@one.firstfloor.org>
    <77c923d17135ad7a3be01d4661b51210.squirrel@mlaier.homeunix.org>
    <20090529163634.GW1065@one.firstfloor.org>
    <2a296336ee03c651417d1abadebf951c.squirrel@mlaier.homeunix.org>
    <20090529182649.GZ1065@one.firstfloor.org>
    <25152b734413b689c1062d16d1b3356b.squirrel@mlaier.homeunix.org>
    <alpine.DEB.2.00.0906021549450.8366@chino.kir.corp.google.com>
    <alpine.DEB.1.10.0906031003450.15621@gentwo.org>
    <alpine.DEB.2.00.0906031119570.3366@chino.kir.corp.google.com>
Mime-Version: 1.0
Content-Transfer-Encoding: 7BIT
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <alpine.DEB.2.00.0906031119570.3366@chino.kir.corp.google.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: David Rientjes <rientjes@google.com>
Cc: Christoph Lameter <cl@linux-foundation.org>, Andi Kleen <andi@firstfloor.org>, linux-numa@vger.kernel.org

Hi,

thank you for the comments.  The vmstat counters finaly put me on the
right track and I owe you all (Andi in particular) a big apology - the bug
was all mine after all.  The NUMA framework is working as expected - no
matter if in fake mode or not.  Sorry for the confusion and thank you for
your patience.

-- 
/"\  Best regards,                      | mlaier@freebsd.org
\ /  Max Laier                          | ICQ #67774661
 X   http://pf4freebsd.love2party.net/  | mlaier@EFnet
/ \  ASCII Ribbon Campaign              | Against HTML Mail and News
