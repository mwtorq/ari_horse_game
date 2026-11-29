import SceneKit
import UIKit

/// Soft HT SoftSparkPlugSocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSparkPlugSocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECWBlooms(on: root)
        addECWStems(on: root)
        addECWLeaves(on: root)
        addECWBees(on: root)
        addECWDew(on: root)
        addECWGrass(on: root)
        addECWButterfly(on: root)
        addECWStone(on: root)
        addECWSoil(on: root)
        addECWCloth(on: root)
        addECWBase(on: root)
        addECWShadow(on: root)
        polishSoftSparkPlugSocketMossCrestMaterials(on: root)
    }

    private static func addECWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSparkPlugSocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECWStems(on root: SCNNode) {
        if root.childNode(withName: "htECWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSparkPlugSocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSparkPlugSocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECWBees(on root: SCNNode) {
        if root.childNode(withName: "htECWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSparkPlugSocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECWDew(on root: SCNNode) {
        if root.childNode(withName: "htECWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSparkPlugSocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECWGrass(on root: SCNNode) {
        if root.childNode(withName: "htECWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSparkPlugSocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSparkPlugSocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECWStone(on root: SCNNode) {
        if root.childNode(withName: "htECWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSparkPlugSocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECWSoil(on root: SCNNode) {
        if root.childNode(withName: "htECWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSparkPlugSocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECWCloth(on root: SCNNode) {
        if root.childNode(withName: "htECWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSparkPlugSocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECWBase(on root: SCNNode) {
        if root.childNode(withName: "htECWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSparkPlugSocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECWShadow(on root: SCNNode) {
        if root.childNode(withName: "htECWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSparkPlugSocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSparkPlugSocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
