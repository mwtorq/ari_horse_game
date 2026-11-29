import SceneKit
import UIKit

/// Soft HT SoftNeedleBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCMBlooms(on: root)
        addKCMStems(on: root)
        addKCMLeaves(on: root)
        addKCMBees(on: root)
        addKCMDew(on: root)
        addKCMGrass(on: root)
        addKCMButterfly(on: root)
        addKCMStone(on: root)
        addKCMSoil(on: root)
        addKCMCloth(on: root)
        addKCMBase(on: root)
        addKCMShadow(on: root)
        polishSoftNeedleBrushMossCrestMaterials(on: root)
    }

    private static func addKCMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCMStems(on root: SCNNode) {
        if root.childNode(withName: "htKCMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCMBees(on root: SCNNode) {
        if root.childNode(withName: "htKCMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCMDew(on root: SCNNode) {
        if root.childNode(withName: "htKCMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCMStone(on root: SCNNode) {
        if root.childNode(withName: "htKCMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCMBase(on root: SCNNode) {
        if root.childNode(withName: "htKCMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCMShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softNeedleBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
