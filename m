Received: from smtp.kernel.org (aws-us-west-2-korg-mail-1.web.codeaurora.org [10.30.226.201])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FDE15C0
	for <linux-numa@vger.kernel.org>; Tue, 21 Nov 2023 00:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.b="CvNceAuR"
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B561BC433C7;
	Tue, 21 Nov 2023 00:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=linuxfoundation.org;
	s=korg; t=1700527828;
	bh=WydedWHI5hgSzmjYaAgFcEvQrWisnvd0Tah1sl3VwoE=;
	h=Date:From:To:Subject:From;
	b=CvNceAuRphWzOmYaxrAWLD2L6RErAcvRS0swx83RiddKJaarl/BckGI0d9R2nngrG
	 CswqxTitf1HE8YGB7GZ10xnnSrdOWGbrbpD0QFl0pKqmbJeBmgVESUYkE07skKvz0x
	 nhq9SWs8JXgyYp5i/elBvVyu98rsjSgPlrrfYitU=
Date: Mon, 20 Nov 2023 19:50:27 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: linux-numa@vger.kernel.org
Subject: PSA: this list has moved to new vger infra (no action required)
Message-ID: <20231120-faithful-affable-lemur-cbed5e@nitro>
Precedence: bulk
X-Mailing-List: linux-numa@vger.kernel.org
List-Id: <linux-numa.vger.kernel.org>
List-Subscribe: <mailto:linux-numa+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-numa+unsubscribe@vger.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hello, all:

This list has been migrated to new vger infrastructure. No action is required
on your part and there should be no change in how you interact with this list.

This message acts as a verification test that the archives are properly
updating.

If something isn't working or looking right, please reach out to
helpdesk@kernel.org.

Best regards,
-K
