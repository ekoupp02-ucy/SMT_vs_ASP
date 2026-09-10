%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarc(p2,t4,a1).
ptarc(p3,t2,a0).
ptarc(p4,t4,a0).
ptarc(p5,t3,a0).
ptarc(p6,t5,a1).
ptarc(p7,t1,a0).
ptarc(p8,t6,a1).
ptarc(p9,t7,a1).
tparcb(t0,p8,a0,a1).
tparc(t1,p1,a0).
tparc(t2,p5,a0).
tparc(t3,p2,a0).
tparc(t4,p9,a1).
tparc(t4,p9,a0).
tparc(t5,p7,a1).
tparc(t6,p4,a1).
tparc(t7,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
