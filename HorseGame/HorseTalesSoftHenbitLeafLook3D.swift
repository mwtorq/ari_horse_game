import SceneKit
import UIKit

/// Soft HT SoftHenbitLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHenbitLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHblBlooms(on: root)
        addHblStems(on: root)
        addHblLeaves(on: root)
        addHblBees(on: root)
        addHblDew(on: root)
        addHblGrass(on: root)
        addHblButterfly(on: root)
        addHblStone(on: root)
        addHblSoil(on: root)
        addHblCloth(on: root)
        addHblBase(on: root)
        addHblShadow(on: root)
        polishSoftHenbitLeafMaterials(on: root)
    }

    private static func addHblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHenbitLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHblStems(on root: SCNNode) {
        if root.childNode(withName: "htHblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHenbitLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHenbitLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHblBees(on root: SCNNode) {
        if root.childNode(withName: "htHblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHenbitLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHblDew(on root: SCNNode) {
        if root.childNode(withName: "htHblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHenbitLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHblGrass(on root: SCNNode) {
        if root.childNode(withName: "htHblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHenbitLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHenbitLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHblStone(on root: SCNNode) {
        if root.childNode(withName: "htHblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHenbitLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHblSoil(on root: SCNNode) {
        if root.childNode(withName: "htHblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHblCloth(on root: SCNNode) {
        if root.childNode(withName: "htHblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHblBase(on root: SCNNode) {
        if root.childNode(withName: "htHblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHblShadow(on root: SCNNode) {
        if root.childNode(withName: "htHblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHblShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenbitLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHenbitLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
