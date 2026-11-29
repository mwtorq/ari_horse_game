import SceneKit
import UIKit

/// Soft HT SoftCoreHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXZBlooms(on: root)
        addJXZStems(on: root)
        addJXZLeaves(on: root)
        addJXZBees(on: root)
        addJXZDew(on: root)
        addJXZGrass(on: root)
        addJXZButterfly(on: root)
        addJXZStone(on: root)
        addJXZSoil(on: root)
        addJXZCloth(on: root)
        addJXZBase(on: root)
        addJXZShadow(on: root)
        polishSoftCoreHangerMossCrestMaterials(on: root)
    }

    private static func addJXZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXZStems(on root: SCNNode) {
        if root.childNode(withName: "htJXZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXZBees(on root: SCNNode) {
        if root.childNode(withName: "htJXZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXZDew(on root: SCNNode) {
        if root.childNode(withName: "htJXZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXZStone(on root: SCNNode) {
        if root.childNode(withName: "htJXZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXZBase(on root: SCNNode) {
        if root.childNode(withName: "htJXZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCoreHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
