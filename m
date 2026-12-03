Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276017;
	b=KSyLcYjcKEwh1GEV1ydJn0J3zPDpPYTQ9w1o9d2fKyuRAHtnlTAJdzqdP8PQW/VwosUI
	 MUekFWOdHNlawCR05fZBoqDgC98opN054ygulkia01Kobza6nYh21zJSimx8DV4YAMiXr
	 rJ0IjkwJbwfGl9E9fWQwwR5hwkEusiOzSp55Y19XnvHxs5O75rCmVR8gyDnqYxnaTRq7U
	 ApOkCowB9/mRZ3cSXa3R5UNRfYeeTuemn4rSQsNLxQAOR0eXCyo22NKexEgCvF54Z6mtg
	 AOnYKGregC/8Qb1nrQcsc7z4EqUe8o2NqyOjXCT/SSNaxy1/1YR+fl9XbBlfe9iOj3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276017;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:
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
	bh=5nyanJzKh/9YMyr767ObInwaFeQirQesTJaK70RQegQ=;
	b=tmGFWAfI71ES0uevnJcI+uBYp8U2W3Y8U4cREJvE37Zn1L5KzFUiIkn4IPw2MGtVWW/h
	 qezDouvnT9KEE27xpe3/3UPEugAU93UqcvQTawTOMvTf+XclUBePgzkaMbssdaekJ50li
	 NeBAf4dVEgInGkni/HtDIXjmICAYHWx0Ric3cXs8gNmrOKZVK+iaqC8CtacMSknyaqRuA
	 ZueYB49uPtog+BPK6iFChpRdrLnQZycMt/TYdfYmXoC0ks+XDg+NeuvVDYVs8blXYCUNX
	 ssq184QNH03HdRXznihXYt0ZcH/0Z11D0tQtEVrE/EFnwTaigKTKSs1GxNnE7tyOyBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=34ai+Qw0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011069.outbound.protection.outlook.com [52.101.52.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB84E606A322;
	Thu,  3 Dec 2026 05:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB84E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=34ai+Qw0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vMQwevk/jH5cuVTukf3FJVpVL9L49tnvqpTrCmnStL/v8cWtbqaxZuctIVhbW6ewhUF5KtsYpqvwaSGrJjfYSavFV9akkXdPO5f/qVzsQ7PGeIJyLRm9L9IhH42U4fxyJ4NfxVoC20UMnH+QXN4VclaIo3mZPbHl/TZNSjv0yk6YOgMjiFc9l0bhPYmTmVAE1RVZSU4rgrwEN15ekUBaDdAD0T1kJQ1L6g3OkegYZj8I0jbw5AbRHilXdo1sRgcdGCDFufuElbPwXVM7C0nsmMcp0iZT/4GxmPCAbvfy3KLwmI6G1MWmZ32BT9tMm9mApQGS3zqka3rfOf8srzhdvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5nyanJzKh/9YMyr767ObInwaFeQirQesTJaK70RQegQ=;
 b=Wg4bFTdMDDasLKYFnqQ2Ee5zfAKFN6eFkWAsjSlIAuKFEofTyTciRhmQigk/733C6Sw7dW3LUm7733Lq4MVqKxRHyQQJxmHEej8/XbrouIFQYBXRqFlYSjwJ2gfoV17lov5N002aDAPdztKur6IVfsWzzhoyuKkriTvp4j1/YipZX3FcuNooenKsOss8Qw8bL05fVk3TFKLLezJUhMD7fsP4+WJV5x7euf8IBK/MQPjogt2X2qoxfaKoquMO8dDwDKxqU8QbDnPnnASf84TerFPEqLcze31AE3j9o2epZjICh3U38wVlROMsKcNLIlZpxDMV7OFq14faift0SGcqLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5nyanJzKh/9YMyr767ObInwaFeQirQesTJaK70RQegQ=;
 b=34ai+Qw0dfnFKGTHXrisSp9rv8AiZhw/o1iKthQugZE9vSLTJqY+OVVosN7fzbQvTmL09r/0dE9yY9GDMO01LlJv5sEVjBSkxDtgCxqyqiT2+PW/fA1QovSud0DclYCHBT9UIwzXaipDNewV+zAFxewUpBm48qhXqw9/KQGtT3E=
Received: from DS1PR02CA0023.namprd02.prod.outlook.com (2603:10b6:8:44a::19)
 by IA1PR12MB9061.namprd12.prod.outlook.com (2603:10b6:208:3ab::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:33:33 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:8:44a:cafe::1a) by DS1PR02CA0023.outlook.office365.com
 (2603:10b6:8:44a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 05:33:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 05:33:32 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 23:33:26 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 23:33:25 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 23:33:22 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: <broonie@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>
CC: <vaishnav.a@ti.com>, <linux-spi@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
	<amitrkcian2002@gmail.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
Subject: [PATCH v4] spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller
Date: Thu, 3 Dec 2026 11:03:15 +0530
Message-ID: <20261203053315.1473235-1-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|IA1PR12MB9061:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d982a98-7785-4157-0a9e-08df50fef864
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|11063799006|261009223027099003|18002099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	gmhRC5nC+GJ3sopl/u8M7fB4SS4218tdBjz3Ja34rhoYLQJJvafrDUWldLg9I8jLH9hCOVaapYMSCFE5FIPu9oTsJKbNnEYn3qbreHA2btfCm+goY24Pp7OKweHUP+qxweiessA0l0EjHGOc1XcC/fnv5/GXPNEcXTy7gPGM8GLSbRSI+sVYKqrY2iwO4ogNc1nIlUiGolhAuWY+yr6z5XZ/F2ZtiQLx6Xm6qinBX1Pb7+MlrklSHxw9WcNN7+y61GbkyQWwuxsVwf02qZGZUQ8y25oYlZehWAMHOpW1e0hiz5e10Qp1fXcaLsW4fXQ0Tz038mxsdwt572EKYvaBbbC3hcI4NszFH5UC14/6oZo9GCgn/1BS0WUnGrks6/6m5fVWF+1xMnwjU1cKTHkLQQrERRfMqMR64I+gH5JelGxeb3kZfkUWYRzek+P6CfMm91JOWp1A10df2Uo8zf79l4XXxmwXpiwSAjCzcnzqxsqsN7B7z49m4FtOoSAztYjTz53WgtVOftdx1pnsvXVUqEpVxdbk3NVyKGRz7wfunZK7gkPb6Q9EUU2o+hOZ5lI395yCyULyItvTfzJK1xuYBh5pmQjgXP87oWpgsTk5p+R6bWEL4o43DufoaSaObg1FPQHyXFiyENynq5UrwiRJQJrNs+9ImQDU2+igcIg0iVzE+dZT+V2QnmnwOA315k3UaV49tebyuaCacd1/KfHGwA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ylojIDQZfrPbcnXHhDBiw8WCMpCiikYVHWloD42K+Dk0q2cfG9UQb26q7QUq26L6F5rnvISBPLLA3SVAx2fQGg560IXjV4z/BblOxAGHRwvqb6fM1TQ3l5PxQYTqNCaj+fgL79kZ9ShqPyyrV4Hqc/vgLrDbvAPs68JqgPju+K8lGt6AHKuew6RNObwnCVChuBu4GfKYsk4j/e+ZVhUazrEWkquHDncWzU7RcircJTt3VB6+ciJhNzOfEarPrzMU9MCVmF5W7bgcJXYVq7LGeHpGUORMwAGphNwGx3ExLQ4wEfS5P1/P2CITylOkO//5LQvBXE82tYIvia0+2Ua2H+cO8XlySXc9/a7uz8u4AMJBL0O8G2LuoRlY9b24jPhOxgBwjepXxJZLbT6ZEljzJLoYwSaOcVunhq7I4LcU2wg9DvggbBkEM5OQHgV0eP44
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:33:32.8434
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d982a98-7785-4157-0a9e-08df50fef864
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9061

The Cadence Octal SPI (OSPI) controller on AMD Versal SoCs has a single
reset, but the binding requires at least two "resets" and "reset-names"
entries for every compatible, so a Versal DT that describes its reset
fails dtbs_check.

Lower the top-level minItems of "resets" and "reset-names" to 1 so that
the top level covers all variants, then constrain each variant: Versal
takes at most one reset, named "qspi", and all other controllers keep the
existing minimum of two.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
BRANCH: for-next

Changes in v4:
 - Restore the top-level minItems of 1 for 'resets' and 'reset-names'
   and keep the minimum of two for non-Versal controllers.
 - List the Versal reset name as an item instead of an enum.
 - Updated patch description.

Changes in v3:
 - Updates to 'resets' and 'reset-names' removed for non-Versal platforms.
 - Updated patch description.
 - Added Mark's Acked-by tag.

Changes in v2:
 - Removed "resets" & "reset-names" from required properties.
 - To address review comments, removed "maxItems" from "reset-names".
---
 .../bindings/spi/cdns,qspi-nor.yaml           | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
index 891f578b5ac4..8087503f391b 100644
--- a/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
+++ b/Documentation/devicetree/bindings/spi/cdns,qspi-nor.yaml
@@ -17,8 +17,23 @@ allOf:
           contains:
             const: xlnx,versal-ospi-1.0
     then:
+      properties:
+        resets:
+          maxItems: 1
+
+        reset-names:
+          items:
+            - const: qspi
+
       required:
         - power-domains
+    else:
+      properties:
+        resets:
+          minItems: 2
+
+        reset-names:
+          minItems: 2
   - if:
       properties:
         compatible:
@@ -154,11 +169,11 @@ properties:
     maxItems: 1
 
   resets:
-    minItems: 2
+    minItems: 1
     maxItems: 3
 
   reset-names:
-    minItems: 2
+    minItems: 1
     maxItems: 3
     items:
       enum: [ qspi, qspi-ocp, rstc_ref ]
-- 
2.44.4

