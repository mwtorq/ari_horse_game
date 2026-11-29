import SceneKit
import UIKit

/// Soft HT SoftThreadHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYSBlooms(on: root)
        addJYSStems(on: root)
        addJYSLeaves(on: root)
        addJYSBees(on: root)
        addJYSDew(on: root)
        addJYSGrass(on: root)
        addJYSButterfly(on: root)
        addJYSStone(on: root)
        addJYSSoil(on: root)
        addJYSCloth(on: root)
        addJYSBase(on: root)
        addJYSShadow(on: root)
        polishSoftThreadHookBarnMossCrestMaterials(on: root)
    }

    private static func addJYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYSStems(on root: SCNNode) {
        if root.childNode(withName: "htJYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYSBees(on root: SCNNode) {
        if root.childNode(withName: "htJYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYSDew(on root: SCNNode) {
        if root.childNode(withName: "htJYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYSStone(on root: SCNNode) {
        if root.childNode(withName: "htJYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYSBase(on root: SCNNode) {
        if root.childNode(withName: "htJYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThreadHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
