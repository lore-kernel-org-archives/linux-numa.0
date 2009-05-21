From: Frederik Himpe <fhimpe@telenet.be>
Subject: numctl build fix with -Werror=format-security
Date: Thu, 21 May 2009 13:04:32 +0000 (UTC)
Message-ID: <pan.2009.05.21.13.04.30@telenet.be>
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-path: <linux-numa-owner@vger.kernel.org>
Sender: linux-numa-owner@vger.kernel.org
List-ID: <linux-numa.vger.kernel.org>
Content-Type: text/plain; charset="us-ascii"
To: linux-numa@vger.kernel.org

On Mandriva, this patch is needed to build numa 2.0.3-rc3 with the -
Werror=format-security gcc CFLAG.

http://svn.mandriva.com/cgi-bin/viewvc.cgi/packages/cooker/numactl/current/SOURCES/numactl-2.0.2-fix-fmt-errors.patch?view=co

Can you check this patch and include it if it's correct?

-- 
Frederik Himpe

