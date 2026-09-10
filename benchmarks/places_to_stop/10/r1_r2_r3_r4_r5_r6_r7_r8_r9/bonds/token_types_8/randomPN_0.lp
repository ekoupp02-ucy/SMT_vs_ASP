%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t7,a6).
ptarc(p3,t2,a6).
ptarc(p5,t3,a6).
ptarc(p6,t4,a0).
ptarc(p7,t5,a7).
ptarc(p8,t0,a6).
ptarcb(p8,t0,a0,a7).
ptarc(p9,t6,a7).
tparc(t0,p1,a6).
tparcb(t0,p1,a0,a7).
tparc(t1,p6,a0).
tparc(t2,p2,a6).
tparc(t3,p4,a6).
tparc(t4,p3,a0).
tparc(t5,p5,a7).
tparc(t6,p8,a7).
tparc(t7,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a6,0).
holdsbonds(p8,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
