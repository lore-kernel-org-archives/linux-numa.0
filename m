Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=41.216.188.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968110;
	b=SNoysrG5iupOe3ad8EVyMFgH1yipnLpmSgBU5wCbO+t3yrmeebOoVcUZXs7DM2+DwSaq
	 tZB+UFDrvrBJGXu4we0Gbq0G3DVwnVCJXK/z0mJEOdyveD58uAOILzqjvbfalv1ewYMgX
	 rd3o+oZ9tg8FPBLVmcx7xkSX5jTMCZwU4urdOkBQhOz6b4zC2H2uHOxHN01Fnq1z/U3vL
	 GkCY1xPRJEfloaqCgEDGzjS5Jc7aKjFbjJkL3YJxMxFb+p2V15gSJ7eiyMD/zOKPFwaqG
	 UUGXYmoiOVvARREU6r7TReasAUyVwSY1FVEr49SGEFexKWzOaRVG7qJhCKxmXkxvafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968110;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 Reply-To:List-Unsubscribe:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fB1JGnLBmV+a/y1u8h1FhAXBecT/ULHvDVXulGy7KK4=;
	b=pPH601clgTZmLm3Ivdqi+uXkadIeorXPwuFUiKmu9hCc4KLwsbh8P4Erh9gDkXJmLVvT
	 VaTjl44jraF9BEjW3vR+0MFul9Whh8y/6nm98QaABUZUOGDx0SVr82es0rQTBujo81nHI
	 zNLsjYH5SMhmuMrJqULl5CgwaYjwcOrA0ZOXg3YhZsVifHuCLajN6kQ7n9li8SBace2fQ
	 AI3MEriD37suU2lIoDyhZE/Up1mf8CkA5HnojXmD03QPDm60TbKKdTgejTgAJjnDDO1Qg
	 GU9hq8J/CSISpwY8+cpetnoLZmcTvAvowXFhrgXt0JwVP5Vu5heoFmj3Ckd/YqdyXTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rzyxf.com;
	spf=pass smtp.mailfrom=dsn.rzyxf.com;
	dkim=pass header.d=rzyxf.com header.i=@rzyxf.com header.a=rsa-sha256 header.s=mta158r20261207 header.b="rlD2QWF/";
	arc=none smtp.remote-ip=41.216.188.158
Received: from mta158.rzyxf.com (mta158.rzyxf.com [41.216.188.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BE3606A31D
	for <linux-numa@vger.kernel.org>; Fri, 11 Dec 2026 05:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rzyxf.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dsn.rzyxf.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rzyxf.com header.i=@rzyxf.com header.a=rsa-sha256 header.s=mta158r20261207 header.b=rlD2QWF/
Received: from mta158.rzyxf.com (localhost [127.0.0.1])
	by mta158.rzyxf.com (Postfix) with ESMTP id 4BBEC58764
	for <linux-numa@vger.kernel.org>; Fri, 11 Dec 2026 00:48:22 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rzyxf.com;
	s=mta158r20261207; t=1796968102;
	bh=fB1JGnLBmV+a/y1u8h1FhAXBecT/ULHvDVXulGy7KK4=;
	h=From:To:Subject:Date:Reply-To:List-Unsubscribe;
	b=rlD2QWF//v1QPhVBgnQCOXBd1XtiT5EluV5Npt6EuVnI7bCXyYK7q+lSvXGH6p8to
	 jendLlUPNdtYg7YUhHZ7XdTHfwL0fZRIESKW+a1/BgMiYnw+Sac1rQOCj9R1xqMNIH
	 5AeA5nq0N+sUbcvkbglXLO7hAZ8DWo1mpNfjf0a9be3TbBB5r0v9+SND1TnG/UlNu4
	 z2RlNE8H+mP7FXkw3Nf7QBYljuG6GHB/29E5EAB+KHKNWjrT24G1HyxTdSoznRIeEI
	 0bmrsNv/hJ1NOTaDqokk7tiGTXADWxQy38MV56lAHlIDFsDS+dFj+rS4ELhWBIve8h
	 rBocRofKlB1kw==
From: "Stijn Kok (Nijmegen Rijwiel Co)" <order@rzyxf.com>
To: linux-numa@vger.kernel.org
Subject: Electric bicycles and motorcycles held locally in Germany
Date: Fri, 11 Dec 2026 05:48:22 GMT
Message-ID: <cp261210-mta158-b004-12563-a4ae83f2@rzyxf.com>
Reply-To: order@rzyxf.com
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

Hello,

We are getting in touch from Nijmegen Rijwiel Co to introduce our direct fa=
ctory program for Europe. Every model is produced in our own plant and stag=
ed in our German warehouse so regional trade partners can source smoothly.

Our German warehouse holds finished factory stock ready for immediate Europ=
ean allocation throughout the year. Fast transit from Germany reaches partn=
ers across Europe in 3-5 business days, completely sidestepping overseas wa=
it times. You can open comfortably with a small mixed-model trial batch sui=
ted to local roads.

Our manufacturing program spans six core electric two-wheeler categories ta=
ilored to European roads:
- Step-through city and urban electric bicycles: smooth low-entry frames bu=
ilt for frequent town stops.
- Trekking and touring electric bicycles: composed all-day builds for cycle=
 paths and open country roads.
- Folding electric bicycles: neat foldable models ready for rail links, stu=
dio flats, and holidays.
- Mountain and fat-tire electric bicycles: high-traction trail builds suite=
d to mud, sand, and gravel.
- Family and commercial cargo electric bicycles: steady utility builds for =
school runs and local logistics.
- Electric motorcycles and electric mopeds: sleek road two-wheelers made fo=
r easy urban travel.

Core models are stocked right now in Germany, mixed models are welcome in a=
ny batch, and full EU-ready documentation is included.

Our factory partners with independent bicycle shops, local dealers, and reg=
ional distributors expanding their electric range. We actively develop new =
dealers across Europe and welcome ambitious local businesses entering the s=
egment. Digital shops and online stores can also sell our lineup via direct=
 fulfillment from our German warehouse without local storage.

Just reply with three details: your business type (retail shop, dealer, dis=
tributor, or online store), country or region, and categories to review. We=
 will promptly send our full catalogue, technical sheets, German stock list=
, and trade terms.

Warm regards,
Stijn Kok
Nijmegen Rijwiel Co

Prefer not to receive further messages from us? Simply reply with STOP.

