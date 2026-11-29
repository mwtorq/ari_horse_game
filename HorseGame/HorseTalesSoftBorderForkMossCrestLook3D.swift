import SceneKit
import UIKit

/// Soft HT SoftBorderForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBorderForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMBBlooms(on: root)
        addDMBStems(on: root)
        addDMBLeaves(on: root)
        addDMBBees(on: root)
        addDMBDew(on: root)
        addDMBGrass(on: root)
        addDMBButterfly(on: root)
        addDMBStone(on: root)
        addDMBSoil(on: root)
        addDMBCloth(on: root)
        addDMBBase(on: root)
        addDMBShadow(on: root)
        polishSoftBorderForkMossCrestMaterials(on: root)
    }

    private static func addDMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBorderForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMBStems(on root: SCNNode) {
        if root.childNode(withName: "htDMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBorderForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBorderForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMBBees(on root: SCNNode) {
        if root.childNode(withName: "htDMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBorderForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMBDew(on root: SCNNode) {
        if root.childNode(withName: "htDMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBorderForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBorderForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBorderForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMBStone(on root: SCNNode) {
        if root.childNode(withName: "htDMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBorderForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBorderForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBorderForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMBBase(on root: SCNNode) {
        if root.childNode(withName: "htDMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBorderForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMBShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBorderForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBorderForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
