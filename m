Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823784;
	b=4Q0jq2R4Fk+nYLKoRlZ4A0bZWKP/eNHi4ftZB+nmWZmd6jLGdmWa+kubw+76VN8LiMsb
	 k7Hu4Xp0I7t1bHMyjPf5kmlJf2OPdU3Bylu6oJ+n+RPtM1pQqiQIiILOv9RGXvk3x01Td
	 yMI0AyUBV6cVe6TTcQj8SWxWE8H2jRSY2S8IOGSkHx4spxD+sVYX9mRLrMmhrcCXk6KWW
	 D2RWMCl+/RPwlPgjOQrE5JYEm2AaBEiKKHCyfG8D9Ym1Gg6nCJQZJHhH03UPxfhgmToqC
	 BQJYPA+9P+PHS3P9ETOl2gaNmwTM/O/2SKoSg/mFV4uC7k2lzNPaN0wIBc/aErNO3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
	b=SsL49Z7EjBVldwhYfxHePqbTE0QUCKQO41xkYLxFggCk6Vv6AM3lfnyQ1SXYbiPH/eiH
	 J/ypST95ZgXO7Uw8QWsyokvxnpBXD0sagJqwoN9v1OIvlwbq/7b6wcOwJ1+SCwZ0AVgML
	 8iPRq3abwCjXiI++c3dmZLeQe1oh5DbLmbBBxM/UL0vGo2D5VkutSo8pnWX7dsG3n+mQv
	 c8G+DWWdjSxwL7rcPKDXWKwDTsjXtgwZvnb0gkAZj8nIQ4JP3+KhLPlGcTDSR/80J8tiS
	 iS9w+vPJNqxc26+x17OxGX01pE2HA6mczfkQnL0ihn7sd6Fl06zrSe1NZZ9P2U2ocpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kT+9A7JJ;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78718606A335
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78718606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kT+9A7JJ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfe501002eso628353b3a.0
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823784; x=1797428584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=kT+9A7JJcdBLJZVV2qN0jpvAhHTc0Ke30ogjYhg4BhWf3sqXxdb36QL4eGZ6gnPbpQ
         NY1Ge1B3jm3wnfFZ2RjqIWY+tRcm2aL2evuQ5e/IySBA186V9xfryxnBvdyk/rzfJ9az
         oT5KnN+jubfNGT3v0+VscQUDTgZe6wGxTLBeGnQiOfiOWdLULDO0ec0HlDY++JujglI9
         KNVneZxinj0YnSQKIqCtsPqRJGA/M+rbbeSf7AUWYOgbh+7HPtyr0zjDlaojVL5Eek7t
         Cccu5sucTwlQB5dL4wDOrE+JgimT6RlzD7DWSwtl0zvY7dnkWOykP0QtxGmGl2J0rKJ+
         qgxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823784; x=1797428584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=uzBXvUBy2c2mbzLBtbxviGMmZMbHxioO1Q+1GH9YiY6S/VwngLACYN2LWl42h9UuOl
         pzo6SioIDSCoUDJp8/gWV8SuI33NTmRfSNp7Oq0LhvuI2rhaw4V8omIJQPazC/dDYFC8
         gonNltTmyMYDdPsDh9IF/COlRUIiOMBTaw/havLM3S65HAeiJ3Cm31lDpdsG8maxJfF4
         1/nPmJdQQWJHDRmWNtYbyXd72eBmkfRuE8fYq8wKvGafLwb8S8IxWYV84GFV02kinynt
         9tVEqIIRRgvvcpxH6Tm4w48iAHNQ+cnj3MZ9LBmMoTU6bsH39EXl0qEyxbsFlVWKv4Xa
         tAAA==
X-Forwarded-Encrypted: i=1; AL+hErGflGmlENopRqPo4MLLYmDnjUQu4MSqbVDUYSXI4f/I0jt1JsU4ilLXBrO4lsaF4/YLHGx9/2viijE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOfF/HYa7smb/KrRG3E6Vv0Fu4N0TC0O+QG1wjsQ5NE/H7uf3h
	c6aHHFN+HMj5Fsi9dm2hLdPnw6BaQ6sB9vpQ/ETH52UQRn7G8JrnGJ++
X-Gm-Gg: AZFdTZcnhUFKlNt2gFDspQdeBOwnTQXr+lEcXyGsPEHE9XPbIOXwprVFKpey2vyba0v
	5UmvC2w14faZSZWc1M6g6Bxy3eThAzlAsH12ZXpH+EzpUkyEgnD/eh9IEaQ96JhJhR5WwJWKRyj
	LKFAt07+C0SmlrduXMQQYvTzT8KlbYt0o22j14MTqNUgAJ468/NiIT/v4zL/aGJ3JJELte4qJpE
	069llBhBCGLD1PNaJDYz6kEh52HVgNL6o+q4ARBvT6VWAoKr9sayUd9jc9VodBsFHAdNY9X1PFa
	pba/qod1fsl6olDmn7NMWujSQly+VlGh8XL8M3gE7Yw1pNNuJK5C1FfZlRi1/LgADWj4McdS2eJ
	LxN2CUmLM7UecNYs9wKw0wgYoBjujA8ozSYW2zyshp+9l0/YLHP4vjllp6Wc7saHmoxsCyiKN6N
	q2+9dPvoKc3UCAg6ALZDevBCYiGOEqctcBwDFCUOQy2ekvgu/kF3BuYoklYNALq/Zi+tJMLvBq2
	BRBG8SKvMPdommpouRdXkmULtlhBir7lcHqzOSee84jNQWHrRCHcPfmw7tqd81naidV3vQ/SvwA
	EfHFawnXU2gxQLvtP9qIRDcuy5RItqBkYOjsK0ivU/bawF7MJ5qJO0iVqFHm4cRNWdnU6Uz/kJ7
	3R973v2CVxg6gjDIdrOteaSqGmDMTIliklQtCVm1W3YHLNlvOrT4Jz1+qp0xlAvP6
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr3129648a91.57.1796823783715;
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/3] spi: Fix and simplify runtime PM resume error handling
Date: Wed,  9 Dec 2026 21:42:46 +0800
Message-Id: <20261209134249.28957-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This fixes and simplifies how drivers/spi handles a failed runtime PM
resume, by replacing pm_runtime_get_sync() with
pm_runtime_resume_and_get(), one patch per pattern:

  1. an error path that returns without dropping the usage counter,
     leaking it
  2. error paths that call pm_runtime_put_noidle() before returning
  3. setup callbacks that ignore a failed resume and access the
     controller registers anyway

Patch 2 does not change behaviour: the usage counter ends up balanced
as before, the code just no longer has to undo a failed get by hand.
Patch 3 makes setup return the error instead of touching a controller
that may be unclocked or unpowered.

The patches and this cover letter were prepared with the help of an AI
coding assistant (Claude).

Yiwei Lin (3):
  spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
  spi: Use pm_runtime_resume_and_get() to simplify error handling
  spi: Handle runtime PM resume failures in setup

 drivers/spi/spi-fsl-espi.c     |  5 ++++-
 drivers/spi/spi-nxp-fspi.c     |  2 +-
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi-rockchip.c     |  5 ++++-
 drivers/spi/spi-rspi.c         |  5 ++++-
 drivers/spi/spi-s3c64xx.c      |  5 ++++-
 drivers/spi/spi.c              |  3 +--
 7 files changed, 22 insertions(+), 15 deletions(-)

-- 
2.34.1

