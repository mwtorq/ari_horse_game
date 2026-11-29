import SceneKit
import UIKit

/// Soft HT SoftInkSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLPBlooms(on: root)
        addJLPStems(on: root)
        addJLPLeaves(on: root)
        addJLPBees(on: root)
        addJLPDew(on: root)
        addJLPGrass(on: root)
        addJLPButterfly(on: root)
        addJLPStone(on: root)
        addJLPSoil(on: root)
        addJLPCloth(on: root)
        addJLPBase(on: root)
        addJLPShadow(on: root)
        polishSoftInkSignBarnMossCrestMaterials(on: root)
    }

    private static func addJLPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLPStems(on root: SCNNode) {
        if root.childNode(withName: "htJLPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLPBees(on root: SCNNode) {
        if root.childNode(withName: "htJLPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLPDew(on root: SCNNode) {
        if root.childNode(withName: "htJLPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLPStone(on root: SCNNode) {
        if root.childNode(withName: "htJLPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLPBase(on root: SCNNode) {
        if root.childNode(withName: "htJLPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softInkSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
