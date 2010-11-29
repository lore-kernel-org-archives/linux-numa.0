From: Michael Spiegel <michael.m.spiegel@gmail.com>
Subject: Re: numa_get_mems_allowed bug
Date: Mon, 29 Nov 2010 14:19:29 -0500
Message-ID: <AANLkTi=2atfbYrA7+ffB4yJthCkFxKw72vYz1g9qQvFD@mail.gmail.com>
References: <AANLkTi=hURt9Sq7ZB3YMtb_B3mpedbbyyu6GLTLcGEOg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary=20cf3054a6b7873721049635f31c
Return-path: <linux-numa-owner@vger.kernel.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=gamma;
        h=domainkey-signature:mime-version:received:received:in-reply-to
         :references:date:message-id:subject:from:to:content-type;
        bh=7bY3p/GwOpRBAiyWJ6yOVCrcdvUYMsyatkgVWIdC0ys=;
        b=I1B8meVJqV+IT1Tfo69bv5fINHhzwZkBFq4TrMajNUEAQ8Fddsb2nluqPXShj5SH0F
         Ccg6ZCQaMdV+8IRJqZ/nvMKmw9B4opFJMk+IZDRZuBe+1NtEwB1zYsLg68Oc7yGrPkpI
         pjim3KiHIc2UZW+7za5IUnMeBRP4GpBqmd9D8=
In-Reply-To: <AANLkTi=hURt9Sq7ZB3YMtb_B3mpedbbyyu6GLTLcGEOg@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: linux-numa@vger.kernel.org

--20cf3054a6b7873721049635f31c
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

To stimulate some discussion, here is the patch file for the issue.
It does the appropriate error checking.  The patch does not use
getpol(), my question was whether it should call the function or not.

--Michael

On Fri, Nov 26, 2010 at 10:24 PM, Michael Spiegel
<michael.m.spiegel@gmail.com> wrote:
> Happy Thanksgiving to all. =A0It appears that numa_get_mems_allowed()
> does not use the MPOL_F_MEMS_ALLOWED flag. =A0The return value I receive
> when calling this function is an empty nodemask. =A0I've put together a
> hack that uses MPOL_F_MEMS_ALLOWED, and I get the correct nodemask.
> The hack I put together does not do the proper error checking that is
> performed by getpol(). =A0I'm not sure what is the best patch to fix the
> issue. =A0Perhaps add a third argument to getpol() that accepts an
> unsigned long flag?
>
> Cheers,
> --Michael
>

--20cf3054a6b7873721049635f31c
Content-Type: application/octet-stream; name="numactl-mems-allowed.patch"
Content-Disposition: attachment; filename="numactl-mems-allowed.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gh3qtgzv0

ZGlmZiAtcnUgbnVtYWN0bC0yLjAuNi1yYzMtY2xlYW4vbGlibnVtYS5jIG51bWFjdGwtMi4wLjYt
cmMzL2xpYm51bWEuYwotLS0gbnVtYWN0bC0yLjAuNi1yYzMtY2xlYW4vbGlibnVtYS5jCTIwMTAt
MTAtMDcgMDk6MjM6NTEuMDAwMDAwMDAwIC0wNDAwCisrKyBudW1hY3RsLTIuMC42LXJjMy9saWJu
dW1hLmMJMjAxMC0xMS0yOSAxNDoxMzo1Ni44MjM1Mzg2MDAgLTA1MDAKQEAgLTExMzYsNyArMTEz
Niw5IEBACiAJICogY2FuIGNoYW5nZSwgc28gcXVlcnkgb24gZWFjaCBjYWxsLgogCSAqLwogCWJt
cCA9IG51bWFfYWxsb2NhdGVfbm9kZW1hc2soKTsKLQlnZXRwb2woTlVMTCwgIGJtcCk7CisJaWYg
KGdldF9tZW1wb2xpY3koTlVMTCwgYm1wLT5tYXNrcCwgYm1wLT5zaXplICsgMSwgMCwKKwkJCQlN
UE9MX0ZfTUVNU19BTExPV0VEKSA8IDApCisJCW51bWFfZXJyb3IoImdldF9tZW1wb2xpY3kiKTsK
IAlyZXR1cm4gYm1wOwogfQogbWFrZV9pbnRlcm5hbF9hbGlhcyhudW1hX2dldF9tZW1zX2FsbG93
ZWQpOwo=
--20cf3054a6b7873721049635f31c--
