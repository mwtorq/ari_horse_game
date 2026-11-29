import SceneKit
import UIKit

/// Soft HT SoftSensitiveBriarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSensitiveBriarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAWBlooms(on: root)
        addAAWStems(on: root)
        addAAWLeaves(on: root)
        addAAWBees(on: root)
        addAAWDew(on: root)
        addAAWGrass(on: root)
        addAAWButterfly(on: root)
        addAAWStone(on: root)
        addAAWSoil(on: root)
        addAAWCloth(on: root)
        addAAWBase(on: root)
        addAAWShadow(on: root)
        polishSoftSensitiveBriarMossCrestMaterials(on: root)
    }

    private static func addAAWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSensitiveBriarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAWStems(on root: SCNNode) {
        if root.childNode(withName: "htAAWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSensitiveBriarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSensitiveBriarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAWBees(on root: SCNNode) {
        if root.childNode(withName: "htAAWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSensitiveBriarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAWDew(on root: SCNNode) {
        if root.childNode(withName: "htAAWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSensitiveBriarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSensitiveBriarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSensitiveBriarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAWStone(on root: SCNNode) {
        if root.childNode(withName: "htAAWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSensitiveBriarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveBriarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveBriarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAWBase(on root: SCNNode) {
        if root.childNode(withName: "htAAWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveBriarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSensitiveBriarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSensitiveBriarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
