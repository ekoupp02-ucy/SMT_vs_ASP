%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p0,t3,a6).
ptarc(p0,t3,a1).
ptarc(p3,t1,a1).
ptarc(p4,t2,a1).
ptarc(p6,t6,a7).
ptarc(p7,t5,a7).
ptarcb(p8,t0,a1,a7).
ptarc(p9,t4,a6).
tparcb(t0,p7,a1,a7).
tparc(t1,p4,a1).
tparc(t2,p2,a1).
tparc(t3,p5,a7).
tparc(t3,p8,a1).
tparc(t3,p8,a6).
tparc(t4,p1,a6).
tparc(t5,p6,a7).
tparc(t6,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holdsbonds(p8,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
