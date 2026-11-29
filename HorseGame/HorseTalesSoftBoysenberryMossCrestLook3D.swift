import SceneKit
import UIKit

/// Soft HT SoftBoysenberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoysenberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJowBlooms(on: root)
        addJowStems(on: root)
        addJowLeaves(on: root)
        addJowBees(on: root)
        addJowDew(on: root)
        addJowGrass(on: root)
        addJowButterfly(on: root)
        addJowStone(on: root)
        addJowSoil(on: root)
        addJowCloth(on: root)
        addJowBase(on: root)
        addJowShadow(on: root)
        polishSoftBoysenberryMossCrestMaterials(on: root)
    }

    private static func addJowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoysenberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJowStems(on root: SCNNode) {
        if root.childNode(withName: "htJowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoysenberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoysenberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJowBees(on root: SCNNode) {
        if root.childNode(withName: "htJowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoysenberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJowDew(on root: SCNNode) {
        if root.childNode(withName: "htJowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoysenberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJowGrass(on root: SCNNode) {
        if root.childNode(withName: "htJowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoysenberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoysenberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJowStone(on root: SCNNode) {
        if root.childNode(withName: "htJowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoysenberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJowSoil(on root: SCNNode) {
        if root.childNode(withName: "htJowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoysenberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJowCloth(on root: SCNNode) {
        if root.childNode(withName: "htJowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoysenberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJowBase(on root: SCNNode) {
        if root.childNode(withName: "htJowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoysenberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJowShadow(on root: SCNNode) {
        if root.childNode(withName: "htJowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJowShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBoysenberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoysenberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
