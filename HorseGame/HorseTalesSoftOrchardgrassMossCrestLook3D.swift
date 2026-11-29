import SceneKit
import UIKit

/// Soft HT SoftOrchardgrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrchardgrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbwBlooms(on: root)
        addRbwStems(on: root)
        addRbwLeaves(on: root)
        addRbwBees(on: root)
        addRbwDew(on: root)
        addRbwGrass(on: root)
        addRbwButterfly(on: root)
        addRbwStone(on: root)
        addRbwSoil(on: root)
        addRbwCloth(on: root)
        addRbwBase(on: root)
        addRbwShadow(on: root)
        polishSoftOrchardgrassMossCrestMaterials(on: root)
    }

    private static func addRbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrchardgrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbwStems(on root: SCNNode) {
        if root.childNode(withName: "htRbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrchardgrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrchardgrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbwBees(on root: SCNNode) {
        if root.childNode(withName: "htRbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrchardgrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbwDew(on root: SCNNode) {
        if root.childNode(withName: "htRbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrchardgrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrchardgrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrchardgrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbwStone(on root: SCNNode) {
        if root.childNode(withName: "htRbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrchardgrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrchardgrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrchardgrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbwBase(on root: SCNNode) {
        if root.childNode(withName: "htRbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrchardgrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softOrchardgrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrchardgrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
