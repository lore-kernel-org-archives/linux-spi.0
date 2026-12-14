Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239785;
	b=SWsOFXi3Hm2jt39QmbEK64Qb7B0NDRVaRqH5NmK5sklO/KOv4R1BFvRPcL3J/1nvZzxv
	 RNz3/nw+wnB7WjhQVIy6tJAsUDkgV/9wP4sI1Hj6u6LrWpAjREjYStyB7iV1rgfHrTBCW
	 U7/1EX9aGNH84xF4fLYL/xrgOe+nEhIml38SCF13J/31oltX7wuw1g4xkaRL6WZko8Hdt
	 6Kp8OlqR1SKAYdycPiaURvgOMwNYa7nRyJiaw8UCmzjlnzwVQsj4nHl7uqDIDvDPZx38l
	 sj0OCrrHjgNAEZQTWgrFZ5vEoJorDZmW+2fw08T2Dle29AqYfyYCztM3NYxuxiDj6Nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239785;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lBymc82VTB/BZMX2GUzi59aA1b8/ZavSztQy90fNhEA=;
	b=n1wpZ9uk25zriYulcGu6ZyygCorYMNkdOzsP93UhKOn7xH5l/1BocTcLytS01CBwBqE2
	 A9VCfspW/eK7VWSDS4BSyj95jsswUnHazol4ps7VaGtEfp7Q2ZsDsSqC0ROR4TbxeSXKl
	 UG16gOhiMroJRYxMZUr6AuMhahDpzWm2Nxf5T2jtAr/2AGuZFx522G4JNAFQNv021S5bL
	 6C8FGsIVU6PLnx2MxcvY9C1QXvZtq3AC7RiONW96cV82adWtafn7Zw3KYbsaazzCYxpO8
	 4CK2nzxSZO4MPdP6yJLuj/r2iHNfw5Wjoe74lXjx0MDMq/tMSfm1HNd78v6fBIirCpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jbd0UpVR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.69
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013069.outbound.protection.outlook.com [52.101.72.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB386606A32F;
	Mon, 14 Dec 2026 09:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB386606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jbd0UpVR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VLQwbKPHtHH0uJVmXYmuwjCJecGWrJiANhBAfoPDWT2G0W/fclBorcIM9NjVXLHFQIg35h/QL//6bxTkTiWP7gjkz6Aihwyk4FvwHgqNzSbr7QibafbuWrapZzXysno3MNUl7AHbA2Pqon+2+2t+ROrmBphPHsFM0wGv/DCE8keRR5kc77UdJagZiiMycTiqAFRdwGgtu7d/c7g8eEQ9BjZh3E8WC9VAbiSvYtd3P3FZKmxH4BuchqNfiP2HD9aefHZTgwmvhg42URgoSMTtuGq4YYEyzhtxZ2mZjM3zGSCaG6A7scil3gsZvPBipRZsWh94zGjagqanSFtnqEcKhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lBymc82VTB/BZMX2GUzi59aA1b8/ZavSztQy90fNhEA=;
 b=wGbtnhvze4mVo7rQxkAVrpzIpKUBrQKIM4mYOKRWSWSWGsNY84pmXThhNgbaNiJZjiByE4I9FlC7MhBO+8U/9h7IDuvDdzzdm0U1wZfFUK0L5VX5LK3TIOtppkdsM0+NSF25ALe3/CTecD3iLoi8R3MABgJdp+vYkc5xIhehScknxLGoZCPsa+nPW28NAfOxHcd/QkyEFR7gLLgxE2eOULl8bKeOpmbRkrSOERQcbFUcNOuu0NeMlZK0oKHRf1kP3vJsg+9ZAFRCjN8VzPv1ibbPXTG2Su4Jkz2YnMbHPniAqopz8aD1Q9OT5saJVQneY1tsFtch0+QzezxODjseIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=stu.pku.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lBymc82VTB/BZMX2GUzi59aA1b8/ZavSztQy90fNhEA=;
 b=Jbd0UpVRx9T+6ctAvifjUDNgJLLOA4BCqIuw3Qd+ApNePC++1uSsJwHZVs3fkEHrMDfoxEq71oiSRcXN6PyoBZq7HBuhvTvUAUMCVcugF/PIUgO7RBwpnLYqMSNZy/ZJvlBNnGSsyBw162KJUZwm6J357T20iQ0zrvrLx12UkTZ2wEIhAGu57K4ppJygNYUVO+zBYY88q8QunxOk3DIQl3sj0K+6oaRa1BeWSEny9Exq7hX3tpG1e2/jBsCO4yAi8egdyb+GIftLOGkkFTeLsXfvDi2Gs4M+qKg9MOwoDN5twSGJcYpCcK7P26XQS9g7QJNWInI/d77OgX2Q3ux2SQ==
Received: from AM2PEPF0007808B.eurprd02.prod.outlook.com
 (2603:10a6:20f:fff1::571) by PAWPR10MB538034.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:102:3b8::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.6; Mon, 14 Dec
 2026 09:16:19 +0000
Received: from AM2PEPF00070CF3.eurprd02.prod.outlook.com
 (2603:10a6:20f:fff8::285) by AM2PEPF0007808B.outlook.office365.com
 (2603:10a6:20f:fff1::571) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 09:16:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM2PEPF00070CF3.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:16:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 10:17:51 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 10:16:17 +0100
Message-ID: <d86fd61d-a4d3-45a9-8253-0cf7cf7991fa@foss.st.com>
Date: Mon, 14 Dec 2026 10:16:17 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Linux-stm32] [PATCH] spi: stm32: disable the IRQ before
 releasing the DMA channels
To: Hao Jiang <haojiang@stu.pku.edu.cn>, Alain Volmat
	<alain.volmat@foss.st.com>, Mark Brown <broonie@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>
CC: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, <linux-spi@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261212092855.2753230-1-haojiang@stu.pku.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF3:EE_|PAWPR10MB538034:EE_
X-MS-Office365-Filtering-Correlation-Id: 7724a75e-2f20-424f-687d-08df59c2e998
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261009220027099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|6133799003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	pgSbtlSPxRJ2+aT6r8s1xCrFT4HkVfd1qz2YavJ9AXUm79WbPfA1Z7eW0RNTUh2pSbTBpvK/SxkTGKMvkSXFeZiRUpqufQWK3ryvbwtYCz8GflABNBfeQIwe6ViPY28kKEMIDV1JqMJ4l0a/9sbEICYg6dPiQksJ+CotJxB1Y58fNnYs/Zqjt/mY0Tjfy+Thv2iF3SRT8k9SOdVRP7yjs+snSDm+2pN+rt2Ag9azm/lSA+GF1qx6+FCa87gGnb4/gVuVxN26CKGYunJkGd9x3EPnBVq23/BRqS5gYQl5ZA0PX4K2Fa56AliV5Vy+Icwnw7ijPpu8qiVAMy10T6ekD4wiivBJ2ppPgGJRrGRubfxynGfzviIxrJx/eY33rfeSt+LPcNDGWzLjMiiJvy3eJkDl5OeJaklv/SzmVs+Sxgt7sUJCZbccZtZfEc1nhGCl+M4ETREw4R6zFRcLsVEhlZfH+OUo09I0BX8EXLyvFq2WTqKlyzS3Noxq28ivJydokEGd0nA5isCnHwGnZqyf5S/UJQBRQUh16bhRnWDkbcsSAfOaUnQTBLq7Dk+HBHNV7wUGxXFnjCh2/t3/wxMOiCN11DmmRQZhtTXPFVEmzntgZDV7RNRGG3US1+gYMZdFc/b93SON9PsIrdOUf1ankxhBK7K658Y/OmdjNHRl7xnlHQ4B7Bikqnyq97VWhEcdpq4uWlMfMkmWJdkXWIUwXQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(6133799003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jnG1eq/bXwNgotZkSega8vhtujerCgmAfI136Ade7+VRWG1lJwFdfNrYdljhkYHE3nOuamQ6OCSfwy6B0vpDtIPf13rBlc3EPEQPJaLjE08OuccM6/Cbv77KD8yOOAIMrjg6UOekcGyjoqyyA0hqDl2sgzEeezSGYapqsUH2lg90OLi9+Dy9WIZCB1krwkwH5Nw6GWt1sIqok0b6RsYKnm1A/m72vHGZnIPtNd/t+Lk16N5KUyTFnlW2KZV194DGZhXo4HjSk7aQk4MxooZas5m7nF7EKzVM+1tsy+l2imMSpCrAKPP6UPEBWfAAu3v2Dd+9OHIVReMLJEREJGhFkpq51XZ9GHlTNsAeVc95f1Tb5BGTwCqQAF/gP7qov05nLZW4vZZCfkUKovFkRcM+IqzlVm4sGywIppVoOvsMSSJ++5V9lTN0uTJd0Dlt+itm
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:16:18.6587
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7724a75e-2f20-424f-687d-08df59c2e998
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF3.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB538034

Hi,

On 12/12/26 10:28, Hao Jiang wrote:
> stm32_spi_remove() releases the DMA channels while the threaded interrupt
> handler registered by probe is still active: devm_request_threaded_irq() is
> only unwound by the devres release that runs after ->remove() returns. An
> interrupt that arrives between dma_release_channel(ctrl->dma_tx) and that
> release still reaches stm32h7_spi_irq_thread() -> stm32h7_spi_disable(), which
> calls dmaengine_terminate_async(spi->dma_tx) and dereferences the released
> struct dma_chan. On a provider that drops its per-channel resources or the
> channel object in device_free_chan_resources(), this is a slab-use-after-free.
> 
> Reproduced on Linux 7.4-rc6 built with CONFIG_KASAN=y: the threaded handler
> runs after dma_release_channel() has returned, with the IRQ still registered.
> 
> Stop the interrupt before the DMA channels are released: in
> stm32_spi_remove(), after spi_unregister_controller() has returned, after
> spi->cfg->disable() and the runtime PM calls, and immediately before the
> dma_release_channel() calls, disable the IRQ on spi->irq.  The disable is
> deliberately after spi_unregister_controller(): that call unregisters the
> child SPI devices, and their ->remove() callbacks may still perform SPI
> transfers which wait for completion from this threaded handler
> (spi_transfer_wait() waits up to len * 8 / speed_hz * 2 + 200 ms);
> disabling the IRQ earlier would make such transfers time out.  The DMA
> channels are still valid between spi_unregister_controller() and the
> first dma_release_channel(), so the handler can run safely there.  The
> handler stays registered with devm_request_threaded_irq(), so
> devres_release_all() still releases it after remove() returns;
> disable_irq() keeps stm32h7_spi_irq_thread() from being invoked while the
> DMA channels are going away and waits for a hardirq or threaded handler
> that is already running.  No explicit free_irq() is needed.
> 
> 
> Fixes: 6f486556abe3 ("spi: stm32: renaming of spi_master into spi_controller")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_KASAN_INLINE unset,
> CONFIG_DEBUG_SHIRQ=y, SMP). The DMA channel and its provider are modelled
> by a test module because QEMU has no STM32 DMA controller; the spi-stm32
> driver itself is unmodified. Without the patch the KASAN report appears in
> 5/5 runs; with disable_irq() placed after spi_unregister_controller() and
> before the first dma_release_channel() the same test shows no KASAN report
> in 1/1 run and completes normally, while the remove() window is still
> widened and the fake interrupt is still raised every 150 ms inside it (the
> interrupts are discarded because the IRQ is disabled); the handler is still
> entered during remove before the disable point. Builds with zero new
> warnings and checkpatch.pl --no-tree --terse is clean. A reproducer is
> available privately on request.
> 
> 
> Default model, the freed per-channel resource is touched from the driver's
> threaded handler (the report function is the test DMA provider callback):
> 
> Frames marked [test_env] in the reports below are from the test helper
> module that models the missing hardware; they are not part of the driver
> under test.
> 
> [    9.920091] BUG: KASAN: slab-use-after-free in terminate_all+0x47/0x60 [test_env]
> [    9.920114] Write of size 4 at addr ffff88800beaca00 by task irq/26-spi_stm3/81
> [    9.920332]  stm32h7_spi_disable+0xc0/0x1a0 [spi_stm32]
> [    9.920360]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]
> [    9.920909]  dma_chan_put+0x196/0x210
> [    9.920924]  dma_release_channel+0x60/0x150
> [    9.920940]  stm32_spi_remove+0xdf/0x180 [spi_stm32]
> 
> When the provider frees the struct dma_chan itself, the report is in the
> driver:
> [   10.279893] BUG: KASAN: slab-use-after-free in stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
> [   10.279922] Read of size 8 at addr ffff888007d40840 by task irq/26-spi_stm3/81
> [   10.280134]  stm32h7_spi_disable+0x95/0x1a0 [spi_stm32]
> [   10.280161]  stm32h7_spi_irq_thread+0x1ae/0x430 [spi_stm32]
> 
>   drivers/spi/spi-stm32.c |    3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/spi/spi-stm32.c b/drivers/spi/spi-stm32.c
> index 4c3ae546a..05d8d6575 100644
> --- a/drivers/spi/spi-stm32.c
> +++ b/drivers/spi/spi-stm32.c
> @@ -2576,6 +2576,9 @@ static void stm32_spi_remove(struct platform_device *pdev)
>   	pm_runtime_set_suspended(&pdev->dev);
>   	pm_runtime_dont_use_autosuspend(&pdev->dev);
>   
> +	if (spi->irq > 0)
> +		disable_irq(spi->irq);
> +

I think the condition is unnecessary: the spi-stm32 driver can't probe 
in this case.

Regards,
Amelie

>   	if (ctrl->dma_tx)
>   		dma_release_channel(ctrl->dma_tx);
>   	if (ctrl->dma_rx)

