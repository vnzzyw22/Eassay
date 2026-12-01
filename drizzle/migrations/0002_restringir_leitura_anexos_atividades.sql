DROP POLICY IF EXISTS atividades_authed_read ON storage.objects;
CREATE POLICY atividades_authed_read ON storage.objects
FOR SELECT TO authenticated
USING (
  bucket_id = 'atividades'
  AND (
    public.has_role((SELECT auth.uid()), 'admin'::public.app_role)
    OR EXISTS (
      SELECT 1
      FROM public.atividades a
      JOIN public.atividades_salas atsl ON atsl.atividade_id = a.id
      JOIN public.alunos_salas als ON als.sala_id = atsl.sala_id
      WHERE a.anexo_url = storage.objects.name
        AND a.publicada = true
        AND als.aluno_id = (SELECT auth.uid())
    )
  )
);