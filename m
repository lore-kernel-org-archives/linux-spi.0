Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027295;
	b=R0duunsx8402eNGco+fXYn1VNrLdUFvrwLPfvFJH31VdLpVJeHpMEBSVuktOj9U5MaaY
	 2BlCSJAOWVmVRlaUs++6G8dzZb5zHVFVXe1FaZDa+UjF/7FSd/qxFaFCVF/FWEzhSOnRj
	 0mQ5arsONv56oC317kNY8K3K9ozlfzc1zGI5cgxAPUaeG8JV9Xa6Nq2EZU2VmZTdaOuGS
	 KKIVbNcMSiloMYUTnu9SqZCZDEDdDWE7Yb6d3LNlfxQRKti5pZLWnr+s8xe8G3ZNlua9E
	 jaVm6P5Ady9mTh43UFcMMMtej2S9xO4eFf6Z+w6eLJ4SrCsPuQexiZuvw63DuE05w9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
	b=hPEDF0/ENWDh0aVFCLhDywb6db4aQXvyP1IyoV07xdqUJYVYR/N9Nv+Wfo/Pwhm+BZlm
	 mHfp6AlhHJmmAXdzkTcMHSk16HtSh1NjKydtX9ZLY0bD4j73HonI4rsv933on/Ni44PtE
	 nZxteWVcjw2lyIlEs/TX3yhtnyGnJxZiQQcj+L8k0YmBJa0GJdLUY2NdtGoeSdvwxTBB/
	 kULE6UdKnvwd1yTr/vkLlm/uhDQnS2rqIsTbZnZHUdXZsRLY8PikmHXIFXgJTzbmVvEpg
	 6gdk5nCSYXFoFsTKIlm0yYJdMK+5bee2ZVdMV1GaBfYNA+H5ouIqbdZpt/65GsAUc0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf+C81Ps;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A04606A333
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 12:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A04606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf+C81Ps
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f596e11047so6570895ad.0
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 04:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027294; x=1798632094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=rf+C81Ps8QLHm4znf7Lb7aoXGN/FvXORIKk8KD1QLDSFNXV2TZ1SX29xGHmr/dny2B
         TVJmAP8C398S/t6Y5gt5J17LJ5LUDQbkbTMHqP9TdA2CVMF+ATjaWFNTVEuqUThiJHS1
         48R8KScZ7gCe9nvQwH8MoT9hfgKTR0U61ShezGen7eOvuk/PgRKceQfRW7yxvJ1FHMBZ
         Q24hjdmYRdAj4aVanUALEAWhWc2a7Q5hj2bUrtEyzNdA3fZnL5aLLBPhe22RbVLGdjBZ
         Co5rc17xH600Epi7S6x9fsnoSK8T+OCrqk0IhVGp5ywTU2zasq4f7OvalQaE/rw3ygKd
         n7hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027294; x=1798632094;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coR8929OMK0vs12ZQRD37M0zfH25T29Oje9Iejs3YYM=;
        b=H3WL+ol1OWpByvw0bfnQ7J+5POUeITAxrsSWpLvLB1cEobJFq12cC2NzdctnKI4kEE
         /0heKB8c0r4V1H62Nk3urOCCYrdbPS6DZeDjjxqh3Tvow6v0D33VRntfEd1x+jQ7VyyX
         CSTJWSCwONiBPRh1+hrMN5YWjb/xRAxRCKu9q5jmWRofMVvmJ8Hsfve2+O7ZgN4RtDkN
         X6YoVdlWC5q3wgnTznLJCSHkt4C3T8QACBBS29ZSB02/OVq4xKEowlT1UsMv85d/jNa/
         bKO4VOUf8v39TGm686lsRWnSUxpD8LTHO6DhryovRC5jXT8Jj20hEMZoUNECom/T+Foh
         oKVA==
X-Gm-Message-State: AB4q+uFYpR/5LK63nlt8+arCueZmi9GOHP8QEFTWJsUa6NdRAPabG4/x
	KbPAc//XtOHd6hW2MJQH/P+oa6Xu3Ejrtqx06SUlQeIliaC6tGIplflk1CL5shWFfC0=
X-Gm-Gg: AZFdTZc6yYLj5WCwcwr34Fyq6E+mAvIjnXZ8MIiCSb7p/TAVibwfZ1g+Ye+qLBhHiTH
	7noPjHkh9jcTHDiOqmMWzS7q/5GDU344HQI+Tm+02NMsWR+ESGxhIVv4roNeEL/cEpNtkTe/Xj8
	uMK31ErzRFawDQOEKaVtNlNvE5z2Pi9eVCht12KW86d3pRQt6nXXKzydeaQfsfRBYiCF5eW/7hn
	Nmo0QGop/XobjHWeRBWuOoEkFQ//atYHN+Ayc6diUcJ0JOzwZLhrBtcAB9ryMbsir8KUaM+lEQF
	W9cdJnDb/Dt8mVG1g/6XDWReUVdEXSv2utTpPv4efM92gYH2vJugmtEicoLls/8kMS6I9aZDs96
	SIX4Dv+QhFrNgSFw1SpquhUBHWdJSaAs9S4qWZ7Ue+bF/zvwewGsdskqhR+Jb3BIKWrrr4SDVVV
	IdF/MVo7qZLh501B/YOjlddOekpQnqu9kWHhkrEl/9MZudAI36Ms6NJGWg7rsPTTprCEtGlaTzq
	hvkg4CQ9E1ADxmZGMU7bCdlpp1Llmcwi7xorU9FNXYsCBm+a24KIf4j/pMkiQ2ggQXwpP9qvRai
	lQrrRoOjGLFHA6okxxHTalBlaupDwSgHA17rOYEmaZYLNalRhI+Rb+xK8JGdKolvsrdIwbMPFGM
	m2EFukzV6BWvG
X-Received: by 2002:a17:902:f651:b0:2f5:a149:efed with SMTP id d9443c01a7336-2f772300d4bmr43631945ad.55.1798027293609;
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:33 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 0/2] spi: rockchip: Preset mode polarity before asserting chip select
Date: Wed, 23 Dec 2026 20:01:14 +0800
Message-ID: <20261223120116.607-1-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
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

This two-patch series ensures CPOL/CPHA and native SPI_CS_HIGH
(CR0_SOI) are programmed into ROCKCHIP_SPI_CTRLR0 before chip select
is asserted in both the normal and atomic host transfer paths of
drivers/spi/spi-rockchip.c:

1. Implement ->prepare_message() in host mode only to preset CPOL/CPHA
   and native SPI_CS_HIGH before the SPI core asserts chip select
   (after auto_runtime_pm resumes the controller), closing the gap left
   by commit 3a4bf922d42e when switching between devices with different
   clock polarity on a shared bus or after system suspend/resume.
   Skip the register write when CTRLR0 is unchanged and read back
   CTRLR0 after writel_relaxed() so the update lands before asserting
   a GPIO CS. rockchip_spi_setup() is left intact to minimize risk.

2. Call the same helper before spi_set_cs(spi, true, false) in
   rockchip_spi_transfer_atomic(), which bypasses ->prepare_message().

Both patches were compile-tested on arm and arm64 with W=1 and no
warnings.

I tested an equivalent backport of patch 1 on an RK3562 running a
5.10.160 vendor kernel. A temporary module sampled CTRLR0 and SER
around the SPI controller callbacks while alternating between a
mode 3 touchscreen on CS0 and a dummy mode 0 device on CS1. CS1 was
not muxed to a pin.

With ->prepare_message() enabled, CTRLR0[7:6] matched the target mode
before SER selected the device on all 10 transitions (five in each
direction). When the module bypassed ->prepare_message() for the
dummy device only, CTRLR0 still indicated mode 3 at transfer_one()
entry on all five switches to mode 0, with SER already selecting CS1.

The test covered register ordering. I did not measure pin waveforms
or test GPIO CS, active-high CS, suspend/resume or atomic transfers
on hardware.

Wendi Mao (2):
  spi: rockchip: Preset mode polarity in prepare_message before CS
  spi: rockchip: Preset mode polarity before CS in atomic transfers

 drivers/spi/spi-rockchip.c | 42 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

-- 
2.17.1

