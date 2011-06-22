From: Andi Kleen <andi@firstfloor.org>
Subject: Re: a question about the numa information on my machine
Date: Wed, 22 Jun 2011 17:17:02 +0200
Message-ID: <20110622151702.GC3263@one.firstfloor.org>
References: <BANLkTik9Dxx5-9N1XD8fMA6gvkNpzidTtA@mail.gmail.com> <BANLkTim7ViQQfwddQGKzxy5ibm2SUxW2MQ@mail.gmail.com>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <BANLkTim7ViQQfwddQGKzxy5ibm2SUxW2MQ@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: Chia-Hung Lin <ch1028.lin@gmail.com>
Cc: linux-numa@vger.kernel.org

>=20
> =A0 =A0Why there is only one node instead of two? Is there any thing =
wrong
> with=A0my machine?

You have to disable "Node interleaving" (or similarly named) in the BIO=
S
to get NUMA support in the OS.

-Andi
