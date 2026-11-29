import SceneKit
import UIKit

/// Soft HT SoftYarrow accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowLook3D {

    static func applyAll(on root: SCNNode) {
        addYrwBlooms(on: root)
        addYrwStems(on: root)
        addYrwLeaves(on: root)
        addYrwBees(on: root)
        addYrwDew(on: root)
        addYrwGrass(on: root)
        addYrwButterfly(on: root)
        addYrwStone(on: root)
        addYrwSoil(on: root)
        addYrwCloth(on: root)
        addYrwBase(on: root)
        addYrwShadow(on: root)
        polishSoftYarrowMaterials(on: root)
    }

    private static func addYrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrwStems(on root: SCNNode) {
        if root.childNode(withName: "htYrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYrwBees(on root: SCNNode) {
        if root.childNode(withName: "htYrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrwDew(on root: SCNNode) {
        if root.childNode(withName: "htYrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htYrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYrwStone(on root: SCNNode) {
        if root.childNode(withName: "htYrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htYrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htYrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrwBase(on root: SCNNode) {
        if root.childNode(withName: "htYrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htYrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYrwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
