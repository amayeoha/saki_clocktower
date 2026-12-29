-- 사키의 시계탑: 관리자만 팬아트와 이미지 삭제 가능
-- 아래 UUID를 실제 관리자 Auth User UID로 바꾼 뒤 Supabase SQL Editor에서 실행하세요.
-- index.html의 ADMIN_USER_ID에도 같은 UUID를 입력해야 합니다.

-- DELETE 권한 부여 (실제 삭제 가능 여부는 아래 RLS 정책으로 관리자 UID에 제한)
GRANT DELETE ON TABLE public.fanarts TO authenticated;
GRANT DELETE ON TABLE storage.objects TO authenticated;

-- fanarts 테이블: 기존의 넓은 DELETE 허용 정책이 있더라도 관리자로 제한
DROP POLICY IF EXISTS "fanarts_admin_delete_only" ON public.fanarts;
CREATE POLICY "fanarts_admin_delete_only"
ON public.fanarts AS RESTRICTIVE
FOR DELETE TO public
USING (auth.uid() = '293af2bc-de90-4e41-aa7e-e74128c71990'::uuid);

-- 삭제를 허용하는 기본 정책(관리자 UID만 허용)
DROP POLICY IF EXISTS "fanarts_admin_delete_allow" ON public.fanarts;
CREATE POLICY "fanarts_admin_delete_allow"
ON public.fanarts
FOR DELETE TO authenticated
USING (auth.uid() = '293af2bc-de90-4e41-aa7e-e74128c71990'::uuid);

-- Storage 이미지 파일도 관리자만 삭제 가능
DROP POLICY IF EXISTS "fanart_storage_admin_delete_only" ON storage.objects;
CREATE POLICY "fanart_storage_admin_delete_only"
ON storage.objects AS RESTRICTIVE
FOR DELETE TO public
USING (bucket_id = 'fanart' AND auth.uid() = '293af2bc-de90-4e41-aa7e-e74128c71990'::uuid);

DROP POLICY IF EXISTS "fanart_storage_admin_delete_allow" ON storage.objects;
CREATE POLICY "fanart_storage_admin_delete_allow"
ON storage.objects
FOR DELETE TO authenticated
USING (bucket_id = 'fanart' AND auth.uid() = '293af2bc-de90-4e41-aa7e-e74128c71990'::uuid);
