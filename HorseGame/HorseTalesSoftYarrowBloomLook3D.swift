import SceneKit
import UIKit

/// Soft HT SoftYarrowBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addYwbBlooms(on: root)
        addYwbStems(on: root)
        addYwbLeaves(on: root)
        addYwbBees(on: root)
        addYwbDew(on: root)
        addYwbGrass(on: root)
        addYwbButterfly(on: root)
        addYwbStone(on: root)
        addYwbSoil(on: root)
        addYwbCloth(on: root)
        addYwbBase(on: root)
        addYwbShadow(on: root)
        polishSoftYarrowBloomMaterials(on: root)
    }

    private static func addYwbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYwbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwbStems(on root: SCNNode) {
        if root.childNode(withName: "htYwbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYwbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYwbBees(on root: SCNNode) {
        if root.childNode(withName: "htYwbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwbDew(on root: SCNNode) {
        if root.childNode(withName: "htYwbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYwbGrass(on root: SCNNode) {
        if root.childNode(withName: "htYwbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYwbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYwbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwbStone(on root: SCNNode) {
        if root.childNode(withName: "htYwbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwbSoil(on root: SCNNode) {
        if root.childNode(withName: "htYwbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwbCloth(on root: SCNNode) {
        if root.childNode(withName: "htYwbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwbBase(on root: SCNNode) {
        if root.childNode(withName: "htYwbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwbShadow(on root: SCNNode) {
        if root.childNode(withName: "htYwbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYarrowBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
