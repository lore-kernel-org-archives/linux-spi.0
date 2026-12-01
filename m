Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128207;
	b=jGrhjlcEZW5JjJkT0AJomDJb9ENCYJTl3nMKlP4x6IWSnMc6hgRXooMviHOW0PJFz7Dn
	 tVu52JaLX+WgPI6Di9kxKKjEGoNbh7tAe4OpxDTD/Xe6BhdAB1+9UpoxCwT1u6XxhKsya
	 qKOap6HPcn48AF4o+0ppwzoj06Mxs0X8VW99wP+zGJrjHbFvSUWfk10d8tyR4np14PeNG
	 FVneS4y7/rxPAu4M2F1YhhAZLORXglm/mgnpf8TZuC0p+IJ3pQrLf30ho+zLBMRzaKZVj
	 9sr+f6B2AbFk+324Nqnq909OPfE1ifw1yISaZhiGUfa17FcPjJQUghS1c/zJlSZ9bUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=Dj/57g8pl13exM4v/BnmQ9TDHaBtnekc33KTyBlitCM=;
	b=AYYavShlmGgT8iTDeysqfwktq1pwgxEMq55nEty/Z6BntQ9ITuP5T1p9xv2Nvk7UkdDh
	 4uS99y/W62GkDNmmsQs/BIgS/Z0VaM7+aPbD28ytZPojSMgeV9FkCOvRcx0S5iiQHknEK
	 6hoOMvQENIi6G8X5y/7BMx3qv+0OJD44zaZ1NdKWa1UzRllWMrQW11ssbJBstBfUJ+Bcl
	 fSfsvJjkShIuujL/futWG1XbhIPY0mF4oDMm4KDQosvqB7G8vSDxv+kFVSQwef6QT2lSp
	 xmE298QULrirxy/aubJVrk8cOmCcaHiuf8VN3TmZfKfPvndHy6+AH4zbD6uSRbT+dlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/bOLWq3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0F2606A329
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/bOLWq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 971721F000C1;
	Tue,  1 Dec 2026 12:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128206;
	bh=Dj/57g8pl13exM4v/BnmQ9TDHaBtnekc33KTyBlitCM=;
	h=Subject:From:Date:To;
	b=Y/bOLWq3T7Siur2kAY1OM6arE5+Hg5GVNMnudiWTrJLnfMIxjCYDcmjr7fBvfBUAz
	 /mS+wBLY+k2foCuumSY5fCBNlmunYkxYvIwx/zBA6OmD07sNkbp263VvW6xnTilK4d
	 JLp56pIKVVwBLrqg70eTgqycTU/VIW52hmOyXjwHwumfi8xsh4r3PWVjjd9/pYSSl0
	 5wIoM7S/gAMVuodwr4Of8UbUvnhkgKqhwplqN3MDYILV0T9OG1S12be7r6aG6zqJsk
	 Tw9OaP+eQYOWk7aGb7Cqrso8exWSitb1l0ESJM56na7Rtd/hgEAlcgr8OganurJe5n
	 NiLekQzdbf9jg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 73FBE38068C0;
	Tue,  1 Dec 2026 12:30:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179612820497.242726.7472070991762901425.git-patchwork-summary@kernel.org>
Date: Tue, 01 Dec 2026 12:30:04 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: spi: bcm2835: clarify native chip-select fallback
  Submitter: Artem Novak <artem122novak@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1218516/
  Lore link: https://lore.kernel.org/r/20261122082302.170387-1-artem122novak@gmail.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


