ALTER TABLE public.entregas ADD COLUMN IF NOT EXISTS texto_devolvido text;

CREATE OR REPLACE FUNCTION public.proteger_devolucao()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
BEGIN
  IF public.has_role(auth.uid(), 'admin') OR auth.uid() IS NULL THEN
    RETURN NEW;
  END IF;
  IF TG_OP = 'INSERT' THEN
    NEW.devolvida_em := NULL;
    NEW.texto_devolvido := NULL;
  ELSE
    IF NEW.devolvida_em IS NOT NULL AND NEW.devolvida_em IS DISTINCT FROM OLD.devolvida_em THEN
      RAISE EXCEPTION 'Somente a professora pode devolver redações';
    END IF;
    IF NEW.devolvida_em IS NULL THEN
      NEW.texto_devolvido := NULL;
    ELSE
      NEW.texto_devolvido := OLD.texto_devolvido;
    END IF;
  END IF;
  RETURN NEW;
END $$;