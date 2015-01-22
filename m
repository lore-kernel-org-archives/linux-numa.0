From: Martin Ichilevici de Oliveira <iomartin@iomartin.net>
Subject: NUMA page migration: blocking or non-blocking?
Date: Thu, 22 Jan 2015 17:50:28 -0200
Message-ID: <20150122192737.GA3494@gamayun>
Mime-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="gj572EiMnwbLXET9"
Return-path: <linux-numa-owner@vger.kernel.org>
Content-Disposition: inline
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
To: linux-numa@vger.kernel.org


--gj572EiMnwbLXET9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hello,

Is the numa_move_page(), from libnuma, blocking or non-blocking?

Is there a non-blocking function (either from user space or kernel
space)?

I'd like to do some tests with a non-blocking approach, if that's
possible.

Thank you,
Martin

--gj572EiMnwbLXET9
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2

iQIcBAABCAAGBQJUwVSDAAoJEKAgcdgOx8KDGecQAKqZzk3r1VOUJpK23K9U12aC
8ej6Z024X+yc711zeMz09DPvoCxdTwe0gSO19nkYERQjuUKodWlNyHzIDcKZlLym
zyowr3e6B+oOkJQzcMG1EkylI73dmKvGwYcBnoZX349kVNB1MW2z4zu1KcuPqU5/
HRmJonWYZNipW7uuvgGUDO8/MJGchFxSYvXeie6Df27K/Zo3FLj/jGJbS2RsyZOk
FrvnYu2pV1XzBsWdV57C2p/WLDPoZnO7R9p+3hz1kmNVU8Uzcn3fOsNPm/JIg7ox
TzvTx9clsKjosUemYBzjww+GC9dwtWN+w4VmMSbEvPrEi0do8Xoxck86aJcl7/dN
kKen11XXRrB6Q0cbNdRvVzhkg1n9s/HkQFLakWYh1/YLeqokXiAN2JB2dMS+hcIA
yCpRPTiEGMoF7QTqFcNplwY8I6wCuDdAYOr1TmoPb1XzVOcRSp1rAV1FY7wEcNfC
FakxsY6gPEtzNmhhgpi4PFMpi5TURHdusYQZujrT+y/Z1tZra6LZAEyNV8W8oYld
gMEc3CSJesTnjUXM+q/C56wcND2TPidNUZH+Ow4qlxGG1BQykHS8Um6Hol8ng+rs
pihtuiUtNlV6vKRecRDis21sf+lXcOPKNf2+OYBqAVS6Xybv8pFhPSDAqRx2/801
t9yzSxbEjT0Pv5hCaM6g
=WPne
-----END PGP SIGNATURE-----

--gj572EiMnwbLXET9--
