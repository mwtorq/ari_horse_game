import SceneKit
import UIKit

/// Soft HT SoftMarchantiaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarchantiaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKaaBlooms(on: root)
        addKaaStems(on: root)
        addKaaLeaves(on: root)
        addKaaBees(on: root)
        addKaaDew(on: root)
        addKaaGrass(on: root)
        addKaaButterfly(on: root)
        addKaaStone(on: root)
        addKaaSoil(on: root)
        addKaaCloth(on: root)
        addKaaBase(on: root)
        addKaaShadow(on: root)
        polishSoftMarchantiaCrestMaterials(on: root)
    }

    private static func addKaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarchantiaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaaStems(on root: SCNNode) {
        if root.childNode(withName: "htKaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarchantiaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarchantiaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKaaBees(on root: SCNNode) {
        if root.childNode(withName: "htKaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarchantiaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaaDew(on root: SCNNode) {
        if root.childNode(withName: "htKaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarchantiaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htKaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarchantiaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarchantiaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKaaStone(on root: SCNNode) {
        if root.childNode(withName: "htKaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarchantiaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htKaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarchantiaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htKaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarchantiaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaaBase(on root: SCNNode) {
        if root.childNode(withName: "htKaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarchantiaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htKaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKaaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMarchantiaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarchantiaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
