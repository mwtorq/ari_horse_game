import SceneKit
import UIKit

/// Soft HT SoftFoxtailBarleyCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoxtailBarleyCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFxbBlooms(on: root)
        addFxbStems(on: root)
        addFxbLeaves(on: root)
        addFxbBees(on: root)
        addFxbDew(on: root)
        addFxbGrass(on: root)
        addFxbButterfly(on: root)
        addFxbStone(on: root)
        addFxbSoil(on: root)
        addFxbCloth(on: root)
        addFxbBase(on: root)
        addFxbShadow(on: root)
        polishSoftFoxtailBarleyCrestMaterials(on: root)
    }

    private static func addFxbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFxbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoxtailBarleyCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxbStems(on root: SCNNode) {
        if root.childNode(withName: "htFxbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoxtailBarleyCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFxbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoxtailBarleyCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFxbBees(on root: SCNNode) {
        if root.childNode(withName: "htFxbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoxtailBarleyCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxbDew(on root: SCNNode) {
        if root.childNode(withName: "htFxbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoxtailBarleyCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFxbGrass(on root: SCNNode) {
        if root.childNode(withName: "htFxbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoxtailBarleyCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFxbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFxbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoxtailBarleyCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFxbStone(on root: SCNNode) {
        if root.childNode(withName: "htFxbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoxtailBarleyCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFxbSoil(on root: SCNNode) {
        if root.childNode(withName: "htFxbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailBarleyCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxbCloth(on root: SCNNode) {
        if root.childNode(withName: "htFxbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailBarleyCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxbBase(on root: SCNNode) {
        if root.childNode(withName: "htFxbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailBarleyCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFxbShadow(on root: SCNNode) {
        if root.childNode(withName: "htFxbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFxbShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFoxtailBarleyCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoxtailBarleyCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
