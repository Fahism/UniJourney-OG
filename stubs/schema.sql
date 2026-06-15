-- STUB FILE FOR PORTFOLIO SHOWCASE
-- Demonstrates the Row Level Security (RLS) architecture used for multi-tenancy.

-- Example of the strict Multi-Tenant RLS Policy applied across all tables:
CREATE POLICY "tenant_isolation_policy" 
ON public.leads
FOR ALL 
USING (
  tenant_id = (SELECT tenant_id FROM auth.users WHERE id = auth.uid())
);

-- Example of Counselor scoped access:
CREATE POLICY "counselor_scoped_policy" 
ON public.leads
FOR SELECT 
USING (
  counselor = (SELECT name FROM team_members WHERE id = auth.uid())
);
