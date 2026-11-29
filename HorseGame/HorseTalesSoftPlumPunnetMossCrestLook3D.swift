import SceneKit
import UIKit

/// Soft HT SoftPlumPunnetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlumPunnetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDtiBlooms(on: root)
        addDtiStems(on: root)
        addDtiLeaves(on: root)
        addDtiBees(on: root)
        addDtiDew(on: root)
        addDtiGrass(on: root)
        addDtiButterfly(on: root)
        addDtiStone(on: root)
        addDtiSoil(on: root)
        addDtiCloth(on: root)
        addDtiBase(on: root)
        addDtiShadow(on: root)
        polishSoftPlumPunnetMossCrestMaterials(on: root)
    }

    private static func addDtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlumPunnetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtiStems(on root: SCNNode) {
        if root.childNode(withName: "htDtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlumPunnetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlumPunnetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDtiBees(on root: SCNNode) {
        if root.childNode(withName: "htDtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlumPunnetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtiDew(on root: SCNNode) {
        if root.childNode(withName: "htDtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlumPunnetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlumPunnetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlumPunnetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDtiStone(on root: SCNNode) {
        if root.childNode(withName: "htDtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlumPunnetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumPunnetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumPunnetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtiBase(on root: SCNNode) {
        if root.childNode(withName: "htDtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumPunnetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDtiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlumPunnetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlumPunnetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
