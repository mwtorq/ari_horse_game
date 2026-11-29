import SceneKit
import UIKit

/// Soft HT SoftSpeculumSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpeculumSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJYBlooms(on: root)
        addCJYStems(on: root)
        addCJYLeaves(on: root)
        addCJYBees(on: root)
        addCJYDew(on: root)
        addCJYGrass(on: root)
        addCJYButterfly(on: root)
        addCJYStone(on: root)
        addCJYSoil(on: root)
        addCJYCloth(on: root)
        addCJYBase(on: root)
        addCJYShadow(on: root)
        polishSoftSpeculumSetMossCrestMaterials(on: root)
    }

    private static func addCJYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpeculumSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJYStems(on root: SCNNode) {
        if root.childNode(withName: "htCJYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpeculumSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpeculumSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJYBees(on root: SCNNode) {
        if root.childNode(withName: "htCJYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpeculumSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJYDew(on root: SCNNode) {
        if root.childNode(withName: "htCJYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpeculumSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpeculumSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpeculumSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJYStone(on root: SCNNode) {
        if root.childNode(withName: "htCJYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpeculumSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeculumSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeculumSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJYBase(on root: SCNNode) {
        if root.childNode(withName: "htCJYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeculumSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSpeculumSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpeculumSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
