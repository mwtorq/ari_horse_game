import SceneKit
import UIKit

/// Soft HT SoftFernCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFernCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFetBlooms(on: root)
        addFetStems(on: root)
        addFetLeaves(on: root)
        addFetBees(on: root)
        addFetDew(on: root)
        addFetGrass(on: root)
        addFetButterfly(on: root)
        addFetStone(on: root)
        addFetSoil(on: root)
        addFetCloth(on: root)
        addFetBase(on: root)
        addFetShadow(on: root)
        polishSoftFernCrestMaterials(on: root)
    }

    private static func addFetBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFetBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFernCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFetStems(on root: SCNNode) {
        if root.childNode(withName: "htFetStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFernCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFetLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFetLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFernCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFetBees(on root: SCNNode) {
        if root.childNode(withName: "htFetBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFernCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFetDew(on root: SCNNode) {
        if root.childNode(withName: "htFetDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFernCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFetGrass(on root: SCNNode) {
        if root.childNode(withName: "htFetGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFernCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFetButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFetButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFernCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFetStone(on root: SCNNode) {
        if root.childNode(withName: "htFetStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFernCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFetSoil(on root: SCNNode) {
        if root.childNode(withName: "htFetSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFernCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFetCloth(on root: SCNNode) {
        if root.childNode(withName: "htFetCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFernCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFetBase(on root: SCNNode) {
        if root.childNode(withName: "htFetBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFernCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFetShadow(on root: SCNNode) {
        if root.childNode(withName: "htFetShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFetShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFernCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFernCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
