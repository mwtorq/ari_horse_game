import SceneKit
import UIKit

/// Soft HT SoftAjiAmarilloCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjiAmarilloCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAjaBlooms(on: root)
        addAjaStems(on: root)
        addAjaLeaves(on: root)
        addAjaBees(on: root)
        addAjaDew(on: root)
        addAjaGrass(on: root)
        addAjaButterfly(on: root)
        addAjaStone(on: root)
        addAjaSoil(on: root)
        addAjaCloth(on: root)
        addAjaBase(on: root)
        addAjaShadow(on: root)
        polishSoftAjiAmarilloCrestMaterials(on: root)
    }

    private static func addAjaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAjaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjiAmarilloCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjaStems(on root: SCNNode) {
        if root.childNode(withName: "htAjaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjiAmarilloCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAjaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjiAmarilloCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAjaBees(on root: SCNNode) {
        if root.childNode(withName: "htAjaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjiAmarilloCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjaDew(on root: SCNNode) {
        if root.childNode(withName: "htAjaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjiAmarilloCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAjaGrass(on root: SCNNode) {
        if root.childNode(withName: "htAjaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjiAmarilloCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAjaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAjaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjiAmarilloCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjaStone(on root: SCNNode) {
        if root.childNode(withName: "htAjaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjiAmarilloCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjaSoil(on root: SCNNode) {
        if root.childNode(withName: "htAjaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAjiAmarilloCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjaCloth(on root: SCNNode) {
        if root.childNode(withName: "htAjaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAjiAmarilloCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjaBase(on root: SCNNode) {
        if root.childNode(withName: "htAjaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAjiAmarilloCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjaShadow(on root: SCNNode) {
        if root.childNode(withName: "htAjaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjaShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAjiAmarilloCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjiAmarilloCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
