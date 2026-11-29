import SceneKit
import UIKit

/// Soft HT SoftNagaBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNagaBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLyyBlooms(on: root)
        addLyyStems(on: root)
        addLyyLeaves(on: root)
        addLyyBees(on: root)
        addLyyDew(on: root)
        addLyyGrass(on: root)
        addLyyButterfly(on: root)
        addLyyStone(on: root)
        addLyySoil(on: root)
        addLyyCloth(on: root)
        addLyyBase(on: root)
        addLyyShadow(on: root)
        polishSoftNagaBloomCrestMaterials(on: root)
    }

    private static func addLyyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLyyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNagaBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLyyStems(on root: SCNNode) {
        if root.childNode(withName: "htLyyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNagaBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLyyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLyyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNagaBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLyyBees(on root: SCNNode) {
        if root.childNode(withName: "htLyyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNagaBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLyyDew(on root: SCNNode) {
        if root.childNode(withName: "htLyyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNagaBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLyyGrass(on root: SCNNode) {
        if root.childNode(withName: "htLyyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNagaBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLyyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLyyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNagaBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLyyStone(on root: SCNNode) {
        if root.childNode(withName: "htLyyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNagaBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLyySoil(on root: SCNNode) {
        if root.childNode(withName: "htLyySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNagaBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLyyCloth(on root: SCNNode) {
        if root.childNode(withName: "htLyyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNagaBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLyyBase(on root: SCNNode) {
        if root.childNode(withName: "htLyyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNagaBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLyyShadow(on root: SCNNode) {
        if root.childNode(withName: "htLyyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLyyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNagaBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNagaBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
