Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587646;
	b=BP5NHUSZOpQJh4ruBsn9Soqv0sdQPdvKAmoG4SGJ/DNJRZUSUfY7LNNSeY+QthGUtqp1
	 KKR5ZyjO8mxai0Z/WOQWdZ4LQqxTvYuL0dOAiR6Dyf74KWnlgoBeONT0R3umjDdKiM21r
	 K5xcRHK9iqP6FBZtoQ68k3Bu7weWhmTuyioorap6gtb21XtomRs9uju03Ei/jISNEMNuU
	 PLXkRtO+Tcblgv+XVrt78/mzejwwcOukoY7iZLDIZCbjOezroNMpkK2ArEIYn2pPKsCSR
	 C5GY/2GGOYiRAhdqiXWPVI5UkSgtdwks678Htt5sb//fQW/C1zS+5oATte2JkSqjrIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
	b=YAfrAcsnfi94Zq9rqfI77nMq7gKt5eLQ4WUf8mWOMdxBZk4zBjFDRYKSiNfKHHjk9x/G
	 wniEZvvNY0Pa2daAJCA0EADc41PWlAbRwiF8mBMfZTd4YXn5eSU/wDauee9ZYcAlicrdG
	 kGXTW09yuLujVBs890Yh2spham9dsVMruo8OBc1MmnKEHK3KY1+dp4jqHLLegNdMoTCaO
	 gMaF4XBJqGKJSNy2Ur+tDudLhxFpiQNtilMNCIi+DRDylogdSgd7Haqsi4Tqmuek3O2ez
	 h2GY5a39ujhWt2wJYuVhK0zCmuiSU/l4E0adykbzPq7pZdk2vr1NNfyh4gu+Z2Xg8sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b="n/PUZU9d";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAFA606A69A
	for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 09:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAFA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=n/PUZU9d
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso12197385ad.2
        for <linux-spi@vger.kernel.org>; Fri, 18 Dec 2026 01:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587646; x=1798192446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
        b=n/PUZU9dHZNcubESVNvQHZA6kGZdcLxqseLZVjDOcuTj9Owz5TM6V81fWQyA2vKv0F
         rp55EtaNO6ncIad/WQjR0b9dbZ/0WZVfNCqIpMEucOXZoI5eavg7AAaCX3+1BPArWuJ4
         DwKWWceoiO+ghvYziH18nM1h/YYZKW0foawBXJ4vEqHz/McY1dFTopuT9U7nBn7vMY3h
         ZuTilnJ1Ur4T9kuV5g4AzCKA/lBw7iLomkddbb6U2OviJAkY6JnrWcb1u/Up8Y0oYvqy
         O05WkrYHkNgUSHPyLt0ZK9GkX0pCUBuE5U70WyWbW4Y6D8kdr06/dNxqHUVGf5D/zotd
         AKqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587646; x=1798192446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0h0Hy44vduNOkxzDDh5pcnbM0hbsA0DHzLzA34tCNY=;
        b=dm0pRwxAWbuFtbFVjMHlM+p8iIzke6cEKyIwGEKiVdbaqSaqzOU+VHb/pSCUujwSxZ
         nM1bENvGxXBkH+CZDXstculcakjeC8cuaRrowJ8rNFGwCjo3cH0Dfofdvsy2Fu7vfBUA
         IJV2arQ749eTzIAvrAIscOaApXED84dtlFOQOiyclYOavqeiq1LVdZVOAFzTZsHHZ5JO
         IVr06UaNP69JKnH8S7pY6tNVmF5N30TmE9jCUSTNHYFIWIrlyvM8i7GyuYOlCRcqnj5y
         iMQGr5ocgmR5c8/E4ZadOdBZGZoXw7Z9RLeXg/hWMjmBdFHcLjcnMgpa71szFEn3dBFm
         wMfg==
X-Forwarded-Encrypted: i=1; AL+hErEVFel7JZ4P3gg43Ntco8Qp9EugiwAnWL6I7qaAIF4oar5POcIeWkh1rzhKezU7juMxndPh7ofW9Aw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+aiQrIhM7LpTnQAbSx5zA6uX7wI23r0YycsAohwle+WoMrlbp
	vY2VrEV8Srrhhuwtq5zIj3RAOrmaBHyBGzwTFUCFznfizHyxu3EMlPXNInk8c/gCfKc=
X-Gm-Gg: AZFdTZcd487m1aPcae3+E1Z3J/EwdGdycPab2q/ln8EYECybcU5NFRqnA223N139Ctl
	S834rdlDXy+zsYuKVC6p5BfegA5AJ9+akOfJQ9woNJ3Ixqcm+7VN7OWOdsuAQZ8SAJEaaMKCTyY
	yq3DvjBwaVNZXNipBcrRWs6KWdBnxAyktZdrEtMhM4gA8SBbiKLJLcjMB65K1oyhFNrsu5XIzhX
	L9LpbkUbaSIq+/oBOyLhuXYlCrK5NiyTS9D0zcT4yYI/kNXJ4tPIDAvbIaivBKRgF1KqiQfsyuo
	zre9SHPdgU/buVqjDl+jMrumXNySYXtzn8K9Rnj40OPirTjOISvuIsF0tD9fca2zDim05tUStKT
	TyNxP8RyYYL9lXBUFHTYdTRiM2z8zbOZVpxf2BuYZBbZBau78OvWS9yldfG0dqNgYRv8EFquEJu
	4wOvWK0kxtagPgicqWKzh5afNPeT5Qhpt8tunFEz74IhhKxKCzxYhkm88Ryt1KtywczZrBQHJZX
	jpBxC/xRtCKV9+jiOml92duJpXT1QbsKDAJA07EhSH1bI2VTtJSz4rI2gfzraffX6+DobnjtpJt
	ZqJ/tMgaX1xoTG8B2dGtSj0SGRO3EGJZIR06yDec0hpD92A/1XxZVGn8ndrqvyDyf/MU9sDIFhj
	I39rC59n1FKdueqpkqiaBP+qjfK5qSvGjxIbJ1p24nDahiAF3F6KgZTDr
X-Received: by 2002:a17:902:d4c6:b0:2ed:3c61:bb83 with SMTP id d9443c01a7336-2f548b6e95dmr45445045ad.16.1797587646002;
        Fri, 18 Dec 2026 01:54:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm92605955ad.49.2026.12.18.01.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:05 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Mark Brown <broonie@kernel.org>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	linux-spi@vger.kernel.org
Subject: [RFC PATCH 2/2] spi: npcm-fiu: cap addressed UMA reads to 4 KiB
Date: Fri, 18 Dec 2026 09:54:03 +0000
Message-ID: <20261218095403.4156599-3-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261218095403.4156599-1-william@wkennington.com>
References: <20261218095403.4156599-1-william@wkennington.com>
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

When direct-mapped reads are disabled (desc->nodirmap),
spi_mem_dirmap_read() falls back to spi_mem_no_dirmap_read(), which calls
spi_mem_adjust_op_size() before spi_mem_exec_op(). Without adjust_op_size,
a large UMA read (such as 256 KiB) executes in a single npcm_fiu_read()
call, busy-polling across thousands of 16-byte transactions while holding
ctlr->bus_lock_mutex and ctlr->io_mutex for the entire transfer.

Add npcm_fiu_adjust_op_size() to cap addressed SPI_MEM_DATA_IN operations
outside SPIX mode to NPCM_FIU_MAX_UMA_READ_SIZE (4096 bytes, 256 UMA
chunks). Direct-mapped reads (!desc->nodirmap) do not invoke
spi_mem_adjust_op_size() and remain unaffected; SPIX mode, unaddressed
reads, and writes are unchanged. Callers such as spi_nor_read() already
loop on short returns, allowing controller locks to drop between 4 KiB
chunks, while spi_nor_read_any_reg() only reads short register values.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: broonie/spi.git for-next (drivers/spi/spi-npcm-fiu.c is
  identical between v7.4-rc7 and spi/for-next). See cover letter for
  series summary, build details, and tool-assisted disclosure.
- Runtime testing: tested this exact diff together with patch 1/2 (and
  without any extra spi_nor_read() yield patch) on an ARMv7 NPCM7xx
  board running v7.4-rc7 (CONFIG_PREEMPT_VOLUNTARY=y, SMP) in single-
  wire addressed UMA mode (direct read disabled). Kprobe on
  npcm_fiu_adjust_op_size() recorded 1 call for bs=512, 1 call for
  bs=4096, and 16 calls for bs=65536 (an earlier v7.4-rc7 run with this
  identical diff and the pre-split patch 1/2 also logged addrn=4, dir=1,
  and nbytes 65536 down to 4096 in 4096-byte steps), and all 5/5 SHA-256
  slice checks (including the full 44,630,016-byte rootfs) passed with
  no kernel warnings. Not exercised: SPIX mode, unaddressed reads,
  writes, and direct-mapped reads.

 drivers/spi/spi-npcm-fiu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/spi/spi-npcm-fiu.c b/drivers/spi/spi-npcm-fiu.c
index 7ac4cb773299..6811f34d34b5 100644
--- a/drivers/spi/spi-npcm-fiu.c
+++ b/drivers/spi/spi-npcm-fiu.c
@@ -189,6 +189,7 @@ enum {
 #define NPCM_MAX_CHIP_NUM		4
 #define CHUNK_SIZE			16
 #define UMA_MICRO_SEC_TIMEOUT		150
+#define NPCM_FIU_MAX_UMA_READ_SIZE	4096
 
 enum {
 	FIU0 = 0,
@@ -762,7 +763,22 @@ static int npcm_fiu_setup(struct spi_device *spi)
 	return 0;
 }
 
+static int npcm_fiu_adjust_op_size(struct spi_mem *mem,
+				   struct spi_mem_op *op)
+{
+	struct npcm_fiu_spi *fiu =
+		spi_controller_get_devdata(mem->spi->controller);
+
+	if (!fiu->spix_mode &&
+	    op->data.dir == SPI_MEM_DATA_IN && op->addr.nbytes &&
+	    op->data.nbytes > NPCM_FIU_MAX_UMA_READ_SIZE)
+		op->data.nbytes = NPCM_FIU_MAX_UMA_READ_SIZE;
+
+	return 0;
+}
+
 static const struct spi_controller_mem_ops npcm_fiu_mem_ops = {
+	.adjust_op_size = npcm_fiu_adjust_op_size,
 	.exec_op = npcm_fiu_exec_op,
 	.dirmap_create = npcm_fiu_dirmap_create,
 	.dirmap_read = npcm_fiu_direct_read,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

