Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=163.5.26.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993868;
	b=RyL233JFE/sAVFJrqBy8V0wi13PFVFtSF67XnB4z/oi4LZpBH/lVAchuhNNbQuEMdSu1
	 498IoWFuMyyIhAKqdKz40v04RHKizEGaNWKQ77h0eHkfE1+LpSqrxTnx53PWxduf8L/kU
	 rJqi/JHorqdCsNECbZeH8TkeHBE1969s2VbrbxTkxJNl/TPTSml3IWZ1KUBdif5vFmi7f
	 ToTPimy4Rh0Y/o31JJHtWggTT2IvAjEcbsdoLLLpcrWwMpxXQw9vSSmhh5FVFvhrkMPtT
	 T+M0G3C6rNBU6bXrcyU9VQ314Xlq7VCyzPgkewq35LsbT+myLKElDvTpP/U0RYX2TrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993868;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 Reply-To:List-Unsubscribe:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=daBs9xdLV8pxxsa1mhrus2KYIVDK6CQaPB8HY0LVeJs=;
	b=NhnWWhdj96WOLUSBAa26fH3cDZ8Ugp9VlYqKNzCFobTeBpTSgRScYu2V6V4E0/Zp4u1j
	 6ELK5qEvvplnKPzzmhwp1RrO3AHO2MgUMkbhsuInOykodS5KaB6PJ3mju5AIVLpeSx9+1
	 tiyZlkLkwWqqEGzdEUFItx81+/AkW5xgBrssDjPNuMXgSIjOiDQWKxg14aq8vbJECs5W8
	 mkrCazaUaGk9D/knhXqHIg4LEFR2i8oXcCTjvXloXvE6H9/+NOgm8lStfZVaPp7i1ZXRN
	 BNkrvo9KePAKYCGTyClu3Nne4G59caPn/TlDQIj37M0eI2qBdak691BX1m6eM7HbfHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rzyxf.com;
	spf=pass smtp.mailfrom=dsn.rzyxf.com;
	dkim=pass header.d=rzyxf.com header.i=@rzyxf.com header.a=rsa-sha256 header.s=mta249r20261209 header.b=CB8Mtdao;
	arc=none smtp.remote-ip=163.5.26.105
Received: from mta105.z-s-xgt.com (mta105.z-s-xgt.com [163.5.26.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDAC606A31A
	for <linux-numa@vger.kernel.org>; Wed, 23 Dec 2026 02:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDAC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rzyxf.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dsn.rzyxf.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rzyxf.com header.i=@rzyxf.com header.a=rsa-sha256 header.s=mta249r20261209 header.b=CB8Mtdao
Received: from mta102b.rzyxf.com (localhost [127.0.0.1])
	by mta105.z-s-xgt.com (Postfix) with ESMTP id A9A3E7DB6B0
	for <linux-numa@vger.kernel.org>; Tue, 22 Dec 2026 10:01:01 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rzyxf.com;
	s=mta249r20261209; t=1797933661;
	bh=daBs9xdLV8pxxsa1mhrus2KYIVDK6CQaPB8HY0LVeJs=;
	h=From:To:Subject:Date:Reply-To:List-Unsubscribe:From;
	b=CB8MtdaoBPfkQkELamoGqfgGRBsWHRTgsChkHhNuJYoiqoJ8DnfNA9ZC70YC/5qbn
	 QCcvOBOfrCYJyOQspy6Vl+YCW8YbHfBKe9FgVHaeB42iwlebTo5TZFM2DCqTzYp0nv
	 EOE+BmVjX5jFB10Fo3GWKbwpAMYjllGhOaxdYJzym1L1cJTAU3wq8JLqY6tOc9ihNp
	 uieumB7fCsN4L4Qi5hGTu8JalE7qsJXRVVEwYrQ2+wfp92wdB5zRgW5ekt6oMNjwA6
	 MjMUXAhvsqKK6nrt8VXXj5StzqQvYHHpLvh/gyNFQsPsrn3yiDTA9Wv5s11NAcab0P
	 rGbaxCOebZ1Nw==
From: "Rebecca Vogt (Weimar Fahrradbau)" <order@rzyxf.com>
To: linux-numa@vger.kernel.org
Subject: Evaluate our six segments through a small mixed trial batch
Date: Tue, 22 Dec 2026 10:01:01 GMT
Message-ID: <cp2612r10-mta105-b004-2330-6d83811c@rzyxf.com>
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

Good day,

A brief hello from Rebecca Vogt at Weimar Fahrradbau, where we handle direc=
t partnerships across the European cycle market. Every vehicle we supply is=
 built inside our own factory and positioned customs-cleared in our German =
warehouse.

Because we own both the production floor and our German warehouse, customs-=
cleared electric two-wheelers stay stationed in central Europe throughout t=
he year. EU road transit out of Germany takes 3-5 business days, replacing =
slow sea-container schedules and unpredictable port clearances with calm re=
gional movement. Direct factory oversight also keeps frame finishes and spe=
cifications uniform across repeat runs.

Inside our customs-cleared German warehouse, we keep six complete electric =
two-wheeler lines ready:
- City and commuter step-through electric bicycles: lightweight low-entry b=
uilds shaped for calm handling, daily shopping trips, and routine rides.
- Touring and trekking electric bicycles: adaptable endurance frames built =
for open countryside roads, canal tracks, and active weekend touring.
- Compact folding electric bicycles: tidy fold-flat bicycles tailored to fe=
rry commuters, caravan trips, office desks, and modest flats.
- Off-road mountain fat-tire electric bicycles: high-grip wide-tire builds =
mastering steep woodland passes, loose dirt, and rough rural paths.
- Family and cargo electric bicycles: heavy-load utility frames providing c=
onfident balance for child seats, errands, and neighborhood fleets.
- Street-legal electric motorcycles and mopeds: modern quiet two-wheelers b=
uilt for responsive urban riding without exhaust or engine noise.

We run disciplined batch checks on every factory series and provide complet=
e EU conformity files for trade and showroom clarity. European partners can=
 easily start with a small mixed trial batch drawn directly from ready Germ=
an stock.

Across European cities and regional cycling hubs, we partner directly with =
independent bike shops, regional wholesalers, and online bike stores. Local=
 bicycle retailers and wholesalers rely on our customs-cleared German stock=
 for calm seasonal planning and uniform build standards. Online bike stores=
 operating without own storage can build a complete electric two-wheeler ca=
talog backed by direct fulfillment from our German warehouse.

If your team is shortlisting direct electric two-wheeler factories for the =
seasons ahead, write back briefly with your store type, region, and preferr=
ed categories. Our partner desk will share our up-to-date German stock shee=
t, detailed model specs, EU conformity files, and partner terms.

Sincerely,
Rebecca Vogt
Weimar Fahrradbau

Should this note fall outside your focus, reply STOP and we will take your =
address off our list.

