import SceneKit
import UIKit

/// Soft HT SoftBlasteniaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlasteniaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLnwBlooms(on: root)
        addLnwStems(on: root)
        addLnwLeaves(on: root)
        addLnwBees(on: root)
        addLnwDew(on: root)
        addLnwGrass(on: root)
        addLnwButterfly(on: root)
        addLnwStone(on: root)
        addLnwSoil(on: root)
        addLnwCloth(on: root)
        addLnwBase(on: root)
        addLnwShadow(on: root)
        polishSoftBlasteniaCrestMaterials(on: root)
    }

    private static func addLnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlasteniaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnwStems(on root: SCNNode) {
        if root.childNode(withName: "htLnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlasteniaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlasteniaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLnwBees(on root: SCNNode) {
        if root.childNode(withName: "htLnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlasteniaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnwDew(on root: SCNNode) {
        if root.childNode(withName: "htLnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlasteniaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlasteniaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlasteniaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLnwStone(on root: SCNNode) {
        if root.childNode(withName: "htLnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlasteniaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlasteniaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlasteniaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnwBase(on root: SCNNode) {
        if root.childNode(withName: "htLnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlasteniaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLnwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlasteniaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlasteniaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
