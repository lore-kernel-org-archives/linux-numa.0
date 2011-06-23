From: Alfredo Buttari <alfredo.buttari@enseeiht.fr>
Subject: Re: about the meaning of numactl -i
Date: Thu, 23 Jun 2011 08:45:29 +0200
Message-ID: <BANLkTindBMmpHCY=GC_JVKfnhAp1mMZ8Ag@mail.gmail.com>
References: <BANLkTikq-_Hhr+TAVD7Z34nAiXHHY6SSrA@mail.gmail.com>
	<1308749166.3306.17.camel@eb8530w.localdomain>
Mime-Version: 1.0
Content-Transfer-Encoding: QUOTED-PRINTABLE
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:sender:in-reply-to:references:date
         :x-google-sender-auth:message-id:subject:from:to:cc:content-type
         :content-transfer-encoding;
        bh=FGqZBErT0KIfXFriRPWMk1ZTbxDDX3YyPCRXOiN1/TI=;
        b=pXzM0Pnl6p+pIQwf3axIUZePNQel4GwT4ScpavhJmq7COkkiampigrzv8yPmli5tPA
         BNw5VZpM/5w7aURatNxBcn72lxX2LX8+jNcL/5MplL97orV8OVt/MWHcoKVYZjmTP0xx
         aw+6lymtCgQ6deS0rib03+sSb6b6S1GyE9al4=
In-Reply-To: <1308749166.3306.17.camel@eb8530w.localdomain>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="iso-8859-1"
To: Lee Schermerhorn <Lee.Schermerhorn@hp.com>
Cc: linux-numa@vger.kernel.org

Dear Lee,
thanks a lot for pointing me to this document. I've been looking for
something like this for some time.

best regards

alfredo



On Wed, Jun 22, 2011 at 3:26 PM, Lee Schermerhorn
<Lee.Schermerhorn@hp.com> wrote:
> Alfredo:
>
> Memory interleaving mode [-i] behaves like your first alternative. =A0=
See
> Documentation/vm/numa_memory_policy.txt in the kernel source tree or
> where ever your distro installs it. =A0[kernel-doc-*.rpm, linux-doc*.=
deb]
>
> Lee



--=20
-----------------------------------------
Alfredo Buttari, PhD
CNRS-IRIT
2 rue Camichel, 31071 Toulouse, France
http://buttari.perso.enseeiht.fr
