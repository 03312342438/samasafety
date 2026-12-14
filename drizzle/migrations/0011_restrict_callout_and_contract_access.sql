DROP POLICY IF EXISTS "callouts select" ON public.callout_reports;
CREATE POLICY "callouts select"
ON public.callout_reports
FOR SELECT
TO authenticated
USING (
  private.is_staff((select auth.uid()))
  AND (
    created_by = (select auth.uid())
    OR EXISTS (
      SELECT 1
      FROM public.user_roles ur
      WHERE ur.user_id = (select auth.uid())
        AND ur.role IN ('admin'::public.app_role, 'project_manager'::public.app_role, 'technician'::public.app_role, 'maintenance'::public.app_role)
    )
  )
);

DROP POLICY IF EXISTS "callouts update" ON public.callout_reports;
CREATE POLICY "callouts update"
ON public.callout_reports
FOR UPDATE
TO authenticated
USING (
  private.is_staff((select auth.uid()))
  AND (
    created_by = (select auth.uid())
    OR EXISTS (
      SELECT 1
      FROM public.user_roles ur
      WHERE ur.user_id = (select auth.uid())
        AND ur.role IN ('admin'::public.app_role, 'project_manager'::public.app_role, 'technician'::public.app_role, 'maintenance'::public.app_role)
    )
  )
)
WITH CHECK (
  private.is_staff((select auth.uid()))
  AND (
    created_by = (select auth.uid())
    OR EXISTS (
      SELECT 1
      FROM public.user_roles ur
      WHERE ur.user_id = (select auth.uid())
        AND ur.role IN ('admin'::public.app_role, 'project_manager'::public.app_role, 'technician'::public.app_role, 'maintenance'::public.app_role)
    )
  )
);

DROP POLICY IF EXISTS "Signed-in users can view maintenance contracts" ON public.maintenance_contracts;
CREATE POLICY "Signed-in users can view maintenance contracts"
ON public.maintenance_contracts
FOR SELECT
TO authenticated
USING (
  private.is_staff((select auth.uid()))
  AND (
    created_by = (select auth.uid())
    OR EXISTS (
      SELECT 1
      FROM public.user_roles ur
      WHERE ur.user_id = (select auth.uid())
        AND ur.role IN ('admin'::public.app_role, 'project_manager'::public.app_role, 'technician'::public.app_role, 'maintenance'::public.app_role)
    )
  )
);

CREATE INDEX IF NOT EXISTS callout_reports_created_by_idx ON public.callout_reports (created_by);
CREATE INDEX IF NOT EXISTS maintenance_contracts_created_by_idx ON public.maintenance_contracts (created_by);