%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p0,t5,a0).
ptarcb(p2,t0,a0,a1).
ptarcb(p4,t1,a0,a1).
ptarc(p5,t6,a0).
ptarc(p6,t3,a0).
ptarcb(p9,t4,a0,a1).
tparcb(t0,p8,a0,a1).
tparcb(t1,p1,a0,a1).
tparc(t2,p2,a1).
tparc(t3,p4,a0).
tparcb(t4,p1,a0,a1).
tparc(t5,p6,a0).
tparc(t6,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
