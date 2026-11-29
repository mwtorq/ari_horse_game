import SceneKit
import UIKit

/// Soft HT SoftAreolateCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAreolateCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCewBlooms(on: root)
        addCewStems(on: root)
        addCewLeaves(on: root)
        addCewBees(on: root)
        addCewDew(on: root)
        addCewGrass(on: root)
        addCewButterfly(on: root)
        addCewStone(on: root)
        addCewSoil(on: root)
        addCewCloth(on: root)
        addCewBase(on: root)
        addCewShadow(on: root)
        polishSoftAreolateCrestMaterials(on: root)
    }

    private static func addCewBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCewBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAreolateCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCewStems(on root: SCNNode) {
        if root.childNode(withName: "htCewStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAreolateCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCewLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCewLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAreolateCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCewBees(on root: SCNNode) {
        if root.childNode(withName: "htCewBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAreolateCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCewDew(on root: SCNNode) {
        if root.childNode(withName: "htCewDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAreolateCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCewGrass(on root: SCNNode) {
        if root.childNode(withName: "htCewGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAreolateCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCewButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCewButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAreolateCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCewStone(on root: SCNNode) {
        if root.childNode(withName: "htCewStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAreolateCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCewSoil(on root: SCNNode) {
        if root.childNode(withName: "htCewSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreolateCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCewCloth(on root: SCNNode) {
        if root.childNode(withName: "htCewCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreolateCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCewBase(on root: SCNNode) {
        if root.childNode(withName: "htCewBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreolateCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCewShadow(on root: SCNNode) {
        if root.childNode(withName: "htCewShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCewShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAreolateCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAreolateCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
