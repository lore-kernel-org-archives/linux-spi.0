Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913228;
	b=nCT8owUg1flewTDxZ4H6PKJVxwGdPxvf2XQsdnaUupmt4CmNXK5PRz2sV83lonuw82LS
	 JvBldWkmakbo1v4pIHf15Ae/juQQEaO4DH2d7ASFuwrQy+0eQCe/FpvABDSptCLAvcwjT
	 c1Z7DXzo+BTrRZxx7Mi5tZicqvEoDT79kO8WX33enU5fw6EwElEwkX6QKzKIHYBi+tYqq
	 4WD7rtDRYWQayYxsWo+nB9QQhcV3V22zL/3etm28famA0gJNniD4uLMKKd63MBFd5z3Ro
	 6t/E8bbD1JrOiTerP91OWXnTS+10vZKhDm87NkCxUdWxmjnxU8K4R/kmtFu36sMDCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913228;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=mmZAo6aSas4S5PhIf+REYDKeiIsGrxicPihUsNWc0Dw=;
	b=y7l1emYq832HIDLn04xYmn0XBZCqPQkCAccbdIbZd3GN3Hq8iuX62DnKFEtJfSVPIp4b
	 Z+ctZ9kAEjc7kpbKx//WKT/Lx3YvyEcbaniABvZyia1v+/X7OX3NryulsOmX2J9fmN0d2
	 UM6QoyAO1Pn6/NVHrzcwyM+AjltZKffzI/dybBUIBTkZj7s/wri57tPT8lHw60cnlSeKs
	 2RU/KqB4HrfstaFwDyVHlRhfA1sYDE90FGYU+8NGIrM19DJRT8LeBly74GX6HqvnQ3zxv
	 rG5wSjXL8zSdrEl1cR7kDxlrQxMQ5bwipOnzc0hYuE5at4RAALjyBe7M+bEsAMecNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZnDZWkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6EA606A31A
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 14:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZnDZWkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABBEA1F0092B;
	Thu, 10 Dec 2026 14:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913228;
	bh=mmZAo6aSas4S5PhIf+REYDKeiIsGrxicPihUsNWc0Dw=;
	h=Subject:From:Date:To;
	b=VZnDZWkHRXIb3jRg3PmrR3RDuQDqE4Jjm/F27Olhl2v+WmWqCE12fC/7unCyrpgQ+
	 u2F8/zsISwESWmMk3Se2HvaFjJxutz5BMcZGr5ZrQDLZ7sZmcRgOIQ+9n1HyEl7JFp
	 5nTQHf1tSYX/6fNtcfuEel7//wul0uum2AP8mVFPPLHOHRIvL1hhE6fqgjWIe9+mxy
	 8LMfxsbQw0bjYobOBW/dj3x0wbHX208qXvkRrX7OrPJrO4xfW/a9xLUGV2DeBANFCO
	 npDueNsMgtvq5uoi7Ew2JXl4OC6R4KKXh+EItq2OvdTda8As1qKwSPu6loa/feU465
	 ThoH1SYkQttQw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 992C33808236;
	Thu, 10 Dec 2026 14:33:48 +0000 (UTC)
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
 <179691322719.3096617.12202583482451766211.git-patchwork-housekeeping@kernel.org>
Date: Thu, 10 Dec 2026 14:33:47 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v5] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller (2026-12-10T14:08:02)
  Superseding: [v4] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller (2026-12-03T05:33:15):
    [v4] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller

Checked 266 series in 79.99 seconds.
This project currently has 17378 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

