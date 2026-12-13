Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=163.5.26.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164468;
	b=gdKr0qsfepfuAGLUvpBm6wp+i1APkyAqZAbVmgdmehjcYE1Jm9+T/i51hEQd5iUNmwA0
	 KHLJ7BEW2GfmEupPimcT2LpEr5edWU4vA9LRR9w9tQimKiEJBXeuxzi5ke73URmheKCdQ
	 u9vRY01fqvOdT737rv/Xuy6LykKgofifwa8bc/G9ENYPsZ/nTUqeqCWT2kZoHqrf2BLj9
	 e+O4A2H0C+E94oU3gynXDYsERPY3unBoD11fkY4yaRj76MylD4Ih9PMS2lYgzA1+QMwUO
	 2o+VNR8VQFMmxbvgdU74VZzZZvvymyx7NHwfFENlbXyqXB02DR3iAR5kn0iEKHghvOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164468;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 Reply-To:List-Unsubscribe:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N7gWdph8KUEpxU0u9ZjjykcX4tnJDAaKLKdEGxMHPvY=;
	b=nrORHRwnH0RNl5ux5vv5GpFRLXvkd0rI6pVTCyKG48YcsMN+PCDsoz0ZjcosIlSO39UH
	 xCR7xO3dUl8Pmm7BKkrIvTRP4m+vodkFnl/O/JlBrWV/T8QHpIUQr5HeTxrSfZPW63nBM
	 70Q5BmFZ1PIGxQS7rwiIQaPtKPclSb1VUoZJlLHTaUKK9doKqmqDxiMC0MfrHFzHo1Uqa
	 GYu37OlCpBKk6KXT0BWHeL8q3eyN89TQ/0wbYuCnXmmTEF8lXrpmdNtNKkXZDsZKTisYa
	 CsEDhyioLcb4YkfZULl3OiE3RLcyqSdXHKzMAoqkvM9z/2eLDrOYS2dV1sxe1q+RmlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gongtingmimi.com;
	spf=pass smtp.mailfrom=dsn.gongtingmimi.com;
	dkim=pass header.d=gongtingmimi.com header.i=@gongtingmimi.com header.a=rsa-sha256 header.s=mail3g20261209 header.b=iUUi4BDL;
	arc=none smtp.remote-ip=163.5.26.172
Received: from mta172.gongtingmimi.com (mta172.gongtingmimi.com [163.5.26.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C809A606A327
	for <linux-numa@vger.kernel.org>; Sun, 13 Dec 2026 12:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C809A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gongtingmimi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dsn.gongtingmimi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gongtingmimi.com header.i=@gongtingmimi.com header.a=rsa-sha256 header.s=mail3g20261209 header.b=iUUi4BDL
Received: from mta102b.rzyxf.com (localhost [127.0.0.1])
	by mta172.gongtingmimi.com (Postfix) with ESMTP id 42D432B4131
	for <linux-numa@vger.kernel.org>; Sun, 13 Dec 2026 12:20:47 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gongtingmimi.com;
	s=mail3g20261209; t=1797164447;
	bh=N7gWdph8KUEpxU0u9ZjjykcX4tnJDAaKLKdEGxMHPvY=;
	h=From:To:Subject:Date:Reply-To:List-Unsubscribe:From;
	b=iUUi4BDLZ5ki9VDt102CLn9K59wcbrPc+bubN0zIo4oodugtBHjo021xj/bP/HOF4
	 YgesYc0D4oRQOikfPlNBu0UxqcUrlGxLDBXt2aUnj2TwrBf0IBtkVC4PoVShYsyaEA
	 VM3MEQjNU+BidGKpXEwkuvOf9DtbTem+2lLJWIRJ/d8b+BTqOhclszX37MAmyGhXBa
	 CLLN51RWGFxakH5et/LDfUGGqG2iEFyIgMuQIbNB4VM0DLa4nsxa5iT9c8KamAht6N
	 vbBLEDVqgmZnSVWwi/skOUYFg96hFse+lXykIxTQtWoFAessTauMN6ggmy07a+M04f
	 iZmikCIfy54Qg==
From: "Frederik Nielsen (Leipzig Radmanufaktur)" <info@gongtingmimi.com>
To: linux-numa@vger.kernel.org
Subject: Current German warehouse list: electric bicycles and mopeds
Date: Sun, 13 Dec 2026 12:20:47 GMT
Message-ID: <cp2612r7-mta172-b002-5819-ea3b119d@gongtingmimi.com>
Reply-To: info@gongtingmimi.com
X-Mailing-List: linux-numa@vger.kernel.org
List-Id: <linux-numa.vger.kernel.org>
List-Post: <mailto:linux-numa@vger.kernel.org>
List-Help: <mailto:linux-numa+help@vger.kernel.org>
List-Subscribe: <mailto:linux-numa+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-numa+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-numa+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Good day, team,

We founded Leipzig Radmanufaktur to give European bicycle merchants straigh=
tforward factory access backed by local inventory. Our plant manufactures a=
 complete two-wheeler lineup and keeps ready units inside our German wareho=
use.

Sourcing directly from our factory through our German warehouse turns resto=
cking into a quick regional routine. Fast European transit takes 3-5 busine=
ss days from Germany, sparing your team long maritime timelines and customs=
 paperwork. You are welcome to start with a small mixed-model trial batch b=
efore scaling your top-moving models.

We assemble six distinct electric bicycle and electric motorcycle lines mat=
ching everyday European riding:
- Urban commuter and step-through city electric bicycles: welcoming city fr=
ames pairing neat looks with steady handling.
- Trekking and touring electric bicycles: adaptable cross-country builds ma=
de for cycle paths and winding rural roads.
- Folding electric bicycles: compact commuter models stowing neatly inside =
offices, flats, and weekend motorhomes.
- Mountain and fat-tire electric bicycles: sturdy high-traction builds made=
 for rugged trails and steep backroads.
- Family and commercial cargo electric bicycles: robust utility platforms s=
uited to daily family life and trade loads.
- Electric motorcycles and electric mopeds: dependable zero-exhaust two-whe=
elers tailored for busy town corridors.

Backed by active German stock and flexible mixed-model batches, each model =
arrives with complete EU-ready regulatory documentation.

We work hand in hand with independent bicycle shops, local dealers, and reg=
ional distributors seeking direct manufacturer continuity. Actively develop=
ing new dealers across Europe is a key pillar of our expansion, from first =
batch onward. Online stores are warmly invited to sell our lineup via direc=
t fulfillment from our German warehouse without keeping local storage.

Feel welcome to reply in a line or two with your business type (retail shop=
, dealer, distributor, or online store), country or region, and categories =
of interest. Our team will send our full catalogue, technical sheets, Germa=
n stock list, and trade terms right away.

Wishing you a great week,
Frederik Nielsen
Leipzig Radmanufaktur

A quick STOP reply tells our desk to remove this address right away.

