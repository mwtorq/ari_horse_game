import SceneKit
import UIKit

/// Soft HT SoftPrivet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrivetLook3D {

    static func applyAll(on root: SCNNode) {
        addSpvBlooms(on: root)
        addSpvStems(on: root)
        addSpvLeaves(on: root)
        addSpvBees(on: root)
        addSpvDew(on: root)
        addSpvGrass(on: root)
        addSpvButterfly(on: root)
        addSpvStone(on: root)
        addSpvSoil(on: root)
        addSpvCloth(on: root)
        addSpvBase(on: root)
        addSpvShadow(on: root)
        polishSoftPrivetMaterials(on: root)
    }

    private static func addSpvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSpvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrivetBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpvStems(on root: SCNNode) {
        if root.childNode(withName: "htSpvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrivetStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSpvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrivetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSpvBees(on root: SCNNode) {
        if root.childNode(withName: "htSpvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrivetBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpvDew(on root: SCNNode) {
        if root.childNode(withName: "htSpvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrivetDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSpvGrass(on root: SCNNode) {
        if root.childNode(withName: "htSpvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrivetGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSpvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSpvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrivetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSpvStone(on root: SCNNode) {
        if root.childNode(withName: "htSpvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrivetStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSpvSoil(on root: SCNNode) {
        if root.childNode(withName: "htSpvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrivetSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpvCloth(on root: SCNNode) {
        if root.childNode(withName: "htSpvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrivetCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpvBase(on root: SCNNode) {
        if root.childNode(withName: "htSpvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrivetBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSpvShadow(on root: SCNNode) {
        if root.childNode(withName: "htSpvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSpvShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrivetShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrivetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
