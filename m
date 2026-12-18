Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613384;
	b=fEv4bVf6CtYJjWN4BYOLxCkjKCnR22GfU32dZn3I4GDdDOavqQrGSuBuVQGOYBpM4OzK
	 cbXZCiEez0ZSnsV+VGOr1ptTqTglCLL91H4YS4psVBdIvojNpTJUHKGoLF55E+Ov7Ue7G
	 N94CEpmqfYFzZwoSjg5llyNf/NKMLU+s0esu9T9BwCg0QvumYeptd0BFBosZuo6R/v5i/
	 ZtD65tV6A00nx/kO2ZBMlTasUOrSbeaRruyLw2yiv8Wuq7vWbbhl3ESMOpfNcM2hts4vu
	 Mo4u56/aVBfTlY6PWClDIvmnteIgo6riWaqBeF2PMFi7Fue81ZYUm3KFkpEwwu4ti+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613384;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=ZCSl0r7Fou9VzJ914BFToRBNITN8fRvN7tbN0s/9Z7c=;
	b=cvAShxLL6MAKzzj79T7smsMBvNF9PKanrp/bOVn/n9OWMst3dgXf+X2dgzKNU7DQuZgs
	 TdJRM/DGuY8cgvDpstNEbKiQ/bTWn1L0rzHGZBh8nM1/pq46/lWBH9s4M11akBIhq/Tvf
	 8BNBG/ZljxKMAH9eFtq+uqhpnkrfmyeyO/FU50elSyecBcDOs2Xxm2aRH56pRFYaNqtI4
	 5/J0mtosf7TYxGmVr4a+jHb85OBJ+S2x86ADgCEf2zt2S2m6P8/DMoyadZJS6HIC7n5ma
	 Gnhxrgsvw3swrMJ+GxymM6zg5h2HjNz64NKdipa/mY0KinXLZK1dDVfSMfP9VwZA0ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsn7BEJ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFC4606A32D
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 17:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsn7BEJ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 407A71F000DB;
	Fri, 18 Dec 2026 17:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613384;
	bh=ZCSl0r7Fou9VzJ914BFToRBNITN8fRvN7tbN0s/9Z7c=;
	h=Subject:From:Date:To;
	b=Vsn7BEJ+MQfpQQVt8xYiCNA6KwAWAxqImGPETIFRaIqQlXdy+sqQ5r3Z27IslYpR+
	 7vsnibzN3hI1XDbvuq11AWEmA82ZBtsm6MY5EyORbwfc36NzvvZlScA5/EtCq/IBGH
	 ZvQCKCfGHQSCM55YkbxGgMiW/TdEOhOU27ls1eFGEVmlpyovU4CBPKNuLsU2lZhZ3Z
	 cKaA+JZKVWXCszSoTKusU4mrFjS+erAQyIsK+fIZuzRHDpPBq2gfEZn/8cdP6sHqid
	 4lGFf/uZcA84o5iODkk3Wy4etJNga/qmro57snSjR4jEmfO/awXWUXkKNppffKnCfM
	 nbc4yw+vV0GjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 358B7392ECED;
	Fri, 18 Dec 2026 17:03:04 +0000 (UTC)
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
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179761338290.1340628.1415213629486124624.git-patchwork-housekeeping@kernel.org>
Date: Fri, 18 Dec 2026 17:03:02 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v4] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-12-18T07:10:43)
  Superseding: [v3] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support (2026-12-07T08:57:23):
    [v3,1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
    [v3,2/5] spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
    [v3,3/5] spi: dw-g2: Add support for indirect read and write for spi-mem transfers
    [v3,4/5] spi: dw-g2: Add support for SPI-NAND devices
    [v3,5/5] spi: dw-g2: Add support for memory-mapped XIP

Latest series: [v2] spi: rzv2h-rspi: Add support for analog and digital delay (2026-12-18T10:34:30)
  Superseding: [v1] spi: rzv2h-rspi: Add support for analog and digital delay (2026-12-16T16:36:19):
    spi: rzv2h-rspi: Add support for analog and digital delay

Checked 284 series in 4.96 seconds.
This project currently has 17465 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

