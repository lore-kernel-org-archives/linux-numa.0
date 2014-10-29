From: Martin Ichilevici de Oliveira <iomartin@iomartin.net>
Subject: Re: NUMA balancing degrading performance
Date: Wed, 29 Oct 2014 00:37:36 -0200
Message-ID: <20141029023736.GH31696@gamayun>
References: <20141027180703.GA31696@gamayun>
 <CAGz0_-3ukQGieAQ_NjcW6W9A2R3u5kCUxr4NETy5Z28srsxcNw@mail.gmail.com>
 <20141027212734.GB31696@gamayun>
 <CAGz0_-35AVgP_wVn_Br0+sNwXE8dCzD3y7P0pjwmK+A9tyHzLA@mail.gmail.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="y0Ed1hDcWxc3B7cn"
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <CAGz0_-35AVgP_wVn_Br0+sNwXE8dCzD3y7P0pjwmK+A9tyHzLA@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: Andreas Hollmann <hollmann@in.tum.de>
Cc: linux-numa <linux-numa@vger.kernel.org>


--y0Ed1hDcWxc3B7cn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Oct 28, 2014 at 10:57:37PM +0100, Andreas Hollmann wrote:
> Hi Martin,
>=20
> I had some time to run NPB.
>=20
> LU-HP is not available in NPB 3.3.1, so I used LU instead.
>=20
> With numa balance enabled
> Enabling this option increases the runtime by more then 50 % in the worst=
 case.

Andreas,

Thank you for taking the time to run it in your computer. I ran LU from
NPB 3.1.1 and got results similar to yours (up to 50% performance loss).
Do you have any idea/guess what might be causing it?

Do you know of any benchmark that improves with the automatic NUMA
balancing? I'd like to see how that goes on my machine.

Thanks,
Martin

--y0Ed1hDcWxc3B7cn
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAABCAAGBQJUUFLwAAoJEKAgcdgOx8KDaIsP/Ax90HeTQWb/UYlbG3E1uLg8
PwaPgMv1ORN16NW9lX+tgYWMSfjLuvK5Lag1Cmt+nK7YBcdoy6WJMdSpUAYav+Xk
O36JpA3EKSbvrq3MWyfvm2rszZyIA9sT1bq7upFEAjNnFGCSNqtp33ssl2kDXZX5
JDSUmN1wYsCBR/19fbGehgRpIJgN40f5kcBStZ7MFD89qEUC8j5L34VChYSnghSA
8qv5wk8CbkkBD5SNvsKFT/o0KTkjzptRcNJBDc+9pGE34U3GlJH1dzfgq/m65GCO
xzDQWc6piOimo/fNg/1nBqFsdmk4Ojq++j6qFzObFCaU9xZlJ17nVeLjyq0xnUtF
MT0WdOgFAq7VqgoXPTnAzZUZ+CIh8H6gan10Wdyxm8FjmtnUq7jWWujGEwDVohic
UB7WUwTYRc7x2u+5dJJEwx7OeDd7S3pXKwWzZYMXUzPMotFTcr8icGSeoQentGgU
WFO9fIPayUGVaKIbCypqT1cOBX3iOBi62CpRgGTCD1Lqyjlb0qf15r8IN+6LAHrS
BG4Apnk8vBDLTP3qO7xRHMYyKoXEukf6P6eTulnnma+gGG86M0YlY/3We5b39P7F
0MyGN4n5rZmZTwspE0zkeVRxrTsrK8y15eArDRfFCW1ASynssP0h0xXf099xNYEC
2aK7+PwleUPxIAaMyoRQ
=7qOn
-----END PGP SIGNATURE-----

--y0Ed1hDcWxc3B7cn--
