From: Mike Frysinger <vapier@gentoo.org>
Subject: Re: [PATCH] cleanup build flags a bit
Date: Mon, 2 Mar 2009 20:54:19 -0500
Message-ID: <200903022054.19906.vapier@gentoo.org>
References: <1234123372-9584-1-git-send-email-vapier@gentoo.org> <20090302135641.GA1587@sgi.com>
Mime-Version: 1.0
Content-Type: multipart/signed;
  boundary="nextPart5917397.CbVCO4OgZ3";
  protocol="application/pgp-signature";
  micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Return-path: <linux-numa-owner@vger.kernel.org>
In-Reply-To: <20090302135641.GA1587@sgi.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: Cliff Wickman <cpw@sgi.com>
Cc: linux-numa@vger.kernel.org

--nextPart5917397.CbVCO4OgZ3
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Monday 02 March 2009 08:56:41 Cliff Wickman wrote:
> The patch is in the numactl-2.0.3-rc2.tar.gz tarball at
> ftp://oss.sgi.com/www/projects/libnuma/download/
>
> Any other review and testing is welcome.

the install target creates a man2 dir but doesnt use it

the package comes with a bunch of man8 pages but doesnt install them.  =20
migratepages.8 and migspeed.8 and numastat.8 ...

it'd be nice if the install target supported $(DESTDIR) ... atm it can be=20
mostly faked by only setting prefix when installing ...

the optional install of numa examples is a little odd ... why not just alwa=
ys=20
install them ?

HTH
=2Dmike

--nextPart5917397.CbVCO4OgZ3
Content-Type: application/pgp-signature; name=signature.asc 
Content-Description: This is a digitally signed message part.

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.10 (GNU/Linux)

iQIcBAABAgAGBQJJrI3LAAoJEEFjO5/oN/WBWs4QAM/EXn1aAfPHBMqD1AAUAhEd
H4u/kvzLBc2/SUQ3/o5o70uXrBsPzaUV41CRx+PiozCL5fkjvrDJTMOlMXhLOlVU
FNjpD0V9zr+kNDm+jDZEIHIrt2UjgLi4xRiwsR9jSL0KRLhahqXh0xMd9DU6MWiR
H5yZ/gwQTUKBjCzal9AQ5cERo9clDKBkGuaodpHyfWmoEtQcT7gRrxpVf5zEAc3H
J4tDxtnRuJNQFom4l323sOmnDgPx/n37QgfcfaDEvm1giDE3vkfyjNBat0kedIOT
792W6GDm/ARMGAfgdaDTw1/mKQA9vM9yGE4I2xvYpWxhwWzb/LuaqijlZjhqjq4q
XkDESvtbRFRp0f8j3LW4udY8De56sUtrPRRKVCppd7BIwTGJmGGPOHkPjq3d9h/a
R5ead508fCUVNzGSFAi1KlpVdy+hzFPhBF/3XQx6IutVxPE2L8vVFMwVDN8jorBt
k7GT4RD34i5gSK94wFVr5g1Bh3iJW/1IpoZmv4ZWZ7GwpSWcW+5mmEiDWvuRyaBW
InbA9rjPXj6tHzKXmnJPU6/pN3LmGPPqj+qJpN2qL9OFGPczLrvPSgqmH2bFbd3j
OdblE8QqGw6l1Ajw2RzqRSLekuOMU8XSCGAFcR8BAZUU/Yf+1eRpGPQpL8Iq+6OL
wVYR6YU/QHkMnTnKv6xb
=sYAX
-----END PGP SIGNATURE-----

--nextPart5917397.CbVCO4OgZ3--
