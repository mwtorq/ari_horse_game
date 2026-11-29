import SceneKit
import UIKit

/// Soft HT SoftSealPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKIBlooms(on: root)
        addJKIStems(on: root)
        addJKILeaves(on: root)
        addJKIBees(on: root)
        addJKIDew(on: root)
        addJKIGrass(on: root)
        addJKIButterfly(on: root)
        addJKIStone(on: root)
        addJKISoil(on: root)
        addJKICloth(on: root)
        addJKIBase(on: root)
        addJKIShadow(on: root)
        polishSoftSealPegBarnMossCrestMaterials(on: root)
    }

    private static func addJKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKIStems(on root: SCNNode) {
        if root.childNode(withName: "htJKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKIBees(on root: SCNNode) {
        if root.childNode(withName: "htJKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKIDew(on root: SCNNode) {
        if root.childNode(withName: "htJKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKIStone(on root: SCNNode) {
        if root.childNode(withName: "htJKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKISoil(on root: SCNNode) {
        if root.childNode(withName: "htJKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKICloth(on root: SCNNode) {
        if root.childNode(withName: "htJKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKIBase(on root: SCNNode) {
        if root.childNode(withName: "htJKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSealPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
