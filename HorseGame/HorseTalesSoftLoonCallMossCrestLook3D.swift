import SceneKit
import UIKit

/// Soft HT SoftLoonCallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoonCallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJauBlooms(on: root)
        addJauStems(on: root)
        addJauLeaves(on: root)
        addJauBees(on: root)
        addJauDew(on: root)
        addJauGrass(on: root)
        addJauButterfly(on: root)
        addJauStone(on: root)
        addJauSoil(on: root)
        addJauCloth(on: root)
        addJauBase(on: root)
        addJauShadow(on: root)
        polishSoftLoonCallMossCrestMaterials(on: root)
    }

    private static func addJauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoonCallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJauStems(on root: SCNNode) {
        if root.childNode(withName: "htJauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoonCallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoonCallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJauBees(on root: SCNNode) {
        if root.childNode(withName: "htJauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoonCallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJauDew(on root: SCNNode) {
        if root.childNode(withName: "htJauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoonCallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJauGrass(on root: SCNNode) {
        if root.childNode(withName: "htJauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoonCallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoonCallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJauStone(on root: SCNNode) {
        if root.childNode(withName: "htJauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoonCallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJauSoil(on root: SCNNode) {
        if root.childNode(withName: "htJauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoonCallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJauCloth(on root: SCNNode) {
        if root.childNode(withName: "htJauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoonCallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJauBase(on root: SCNNode) {
        if root.childNode(withName: "htJauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoonCallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJauShadow(on root: SCNNode) {
        if root.childNode(withName: "htJauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJauShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLoonCallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoonCallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
