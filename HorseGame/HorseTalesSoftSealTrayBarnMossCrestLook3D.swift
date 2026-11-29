import SceneKit
import UIKit

/// Soft HT SoftSealTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKXBlooms(on: root)
        addJKXStems(on: root)
        addJKXLeaves(on: root)
        addJKXBees(on: root)
        addJKXDew(on: root)
        addJKXGrass(on: root)
        addJKXButterfly(on: root)
        addJKXStone(on: root)
        addJKXSoil(on: root)
        addJKXCloth(on: root)
        addJKXBase(on: root)
        addJKXShadow(on: root)
        polishSoftSealTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKXStems(on root: SCNNode) {
        if root.childNode(withName: "htJKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKXBees(on root: SCNNode) {
        if root.childNode(withName: "htJKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKXDew(on root: SCNNode) {
        if root.childNode(withName: "htJKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKXStone(on root: SCNNode) {
        if root.childNode(withName: "htJKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKXBase(on root: SCNNode) {
        if root.childNode(withName: "htJKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
