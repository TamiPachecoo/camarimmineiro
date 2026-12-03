-- Permite marcar, por cliente, se o atendimento é feito no mesmo
-- endereço de casa cadastrado ou em um endereço diferente (salão, local
-- do evento, outra casa etc). Usado para pré-preencher e conferir o
-- campo "Local" ao marcar um compromisso na agenda.
alter table public.clientes
  add column if not exists atendimento_mesmo_endereco boolean not null default true,
  add column if not exists endereco_atendimento text;
