import SceneKit
import UIKit

/// Soft HT SoftHenbitBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHenbitBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHbbBlooms(on: root)
        addHbbStems(on: root)
        addHbbLeaves(on: root)
        addHbbBees(on: root)
        addHbbDew(on: root)
        addHbbGrass(on: root)
        addHbbButterfly(on: root)
        addHbbStone(on: root)
        addHbbSoil(on: root)
        addHbbCloth(on: root)
        addHbbBase(on: root)
        addHbbShadow(on: root)
        polishSoftHenbitBloomMaterials(on: root)
    }

    private static func addHbbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHbbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHenbitBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbbStems(on root: SCNNode) {
        if root.childNode(withName: "htHbbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHenbitBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHbbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHenbitBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHbbBees(on root: SCNNode) {
        if root.childNode(withName: "htHbbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHenbitBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbbDew(on root: SCNNode) {
        if root.childNode(withName: "htHbbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHenbitBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHbbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHbbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHenbitBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHbbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHbbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHenbitBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHbbStone(on root: SCNNode) {
        if root.childNode(withName: "htHbbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHenbitBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHbbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHbbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHbbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbbBase(on root: SCNNode) {
        if root.childNode(withName: "htHbbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHbbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHbbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHbbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHenbitBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
