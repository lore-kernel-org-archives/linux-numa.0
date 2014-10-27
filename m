From: Martin Ichilevici de Oliveira <iomartin@iomartin.net>
Subject: Re: NUMA balancing degrading performance
Date: Mon, 27 Oct 2014 19:27:34 -0200
Message-ID: <20141027212734.GB31696@gamayun>
References: <20141027180703.GA31696@gamayun>
 <CAGz0_-3ukQGieAQ_NjcW6W9A2R3u5kCUxr4NETy5Z28srsxcNw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="mojUlQ0s9EVzWg2t"
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
In-Reply-To: <CAGz0_-3ukQGieAQ_NjcW6W9A2R3u5kCUxr4NETy5Z28srsxcNw@mail.gmail.com>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: Andreas Hollmann <hollmann@in.tum.de>
Cc: linux-numa@vger.kernel.org


--mojUlQ0s9EVzWg2t
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Andreas,

Thank you for your reply. Please check my comments inline.

> it would be good to know which applications/benchmarks you were running.
>=20
> Have you tried out some well known and open source benchmarks?
>=20
> NAS Parallel Benchmarks -
> http://www.nas.nasa.gov/publications/npb.html (Fortran Code)
> NPB2.3-omp-C.tgz (C version NPB in OpenMP) -
> http://www.hpcs.cs.tsukuba.ac.jp/omni-compiler/download/NPB2.3-omp-C.tgz
> Stream - http://www.cs.virginia.edu/stream/FTP/Code/stream.c

Sorry, I should have mentioned that. I tried some NAS benchmarks:=20
bt, sp and lu-hp. bt and sp were around 60% slower with the balancing
turned on, and lu-hp was 10 times slower.

I also ran Lulesh, which was roughly 100% slower with the balancing
turned on.

> Do you have "numad" running on your machine? If it is running you
> should stop it.

I checked and it's not running.

Cheers,
Martin

--mojUlQ0s9EVzWg2t
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAABCAAGBQJUTrjGAAoJEKAgcdgOx8KDBL4QAK7NpZankPzqoYa4OjXNfblU
/dUbnxOdk6/uVxFuCdX3UEjtK30EvSb8kQwg47X4I3elhocWUs2c9gQD8Af6qZh+
fzYgfRWxcGbWsEUn9mB9VpORyjmuQZ9HJNuYfpgqCtrbEhLalS4qOzFOCwerDnrU
9CGxBWPuQmrthjv479CGwYnmea6xVf/j30KiWqZiuBapq0eLmorN5aewydonRuLs
vayN+5/O9looghuD10x3g8yjfB5FKMYSoNl6TdaY3j2+b4HYhkxJeWkT9c5d2PmI
+fRmQczyCedivsFSIxzZJ6yksOOjXak/DFF63vgduPIcQbCaiGvaFDUF1NvK63s0
b0Ny1qerBgfRrGidlcFxWkSHcCf2fGAN0y7FcxYXqyenEbwIwFvz/hZPBPeahJn7
/RqWDJn/ia++t8OQONQHXBkrbfCQAo6ZFLS6PW0pX5VKLHzXLyNkEsKQm7I7QkeE
J30796WLPQe9X9UnkbxIC8eLoenLHzSE+Su9OCCvVK+OJ78Z1lTdlO7c8UOK2PuK
EKe782YScIsf5v69e8YRwIbiLDN5Pjc7FPsptn2IBOw7s74FO1PuWvL0OQI2fcP9
sIZJmdwiI9h8M4Cp2MKIwmzRf2KEL+e3CwwJRJQY7vMNY4qm3EuOHDSTDtk7r/CJ
EmewAqzeQVkrM/wyxxX4
=cFnl
-----END PGP SIGNATURE-----

--mojUlQ0s9EVzWg2t--
