import SceneKit
import UIKit

/// Soft HT SoftLoganberryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoganberryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIowBlooms(on: root)
        addIowStems(on: root)
        addIowLeaves(on: root)
        addIowBees(on: root)
        addIowDew(on: root)
        addIowGrass(on: root)
        addIowButterfly(on: root)
        addIowStone(on: root)
        addIowSoil(on: root)
        addIowCloth(on: root)
        addIowBase(on: root)
        addIowShadow(on: root)
        polishSoftLoganberryMossCrestMaterials(on: root)
    }

    private static func addIowBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIowBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoganberryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIowStems(on root: SCNNode) {
        if root.childNode(withName: "htIowStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoganberryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIowLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIowLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoganberryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIowBees(on root: SCNNode) {
        if root.childNode(withName: "htIowBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoganberryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIowDew(on root: SCNNode) {
        if root.childNode(withName: "htIowDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoganberryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIowGrass(on root: SCNNode) {
        if root.childNode(withName: "htIowGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoganberryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIowButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIowButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoganberryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIowStone(on root: SCNNode) {
        if root.childNode(withName: "htIowStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoganberryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIowSoil(on root: SCNNode) {
        if root.childNode(withName: "htIowSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLoganberryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIowCloth(on root: SCNNode) {
        if root.childNode(withName: "htIowCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLoganberryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIowBase(on root: SCNNode) {
        if root.childNode(withName: "htIowBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLoganberryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIowShadow(on root: SCNNode) {
        if root.childNode(withName: "htIowShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIowShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLoganberryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoganberryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
