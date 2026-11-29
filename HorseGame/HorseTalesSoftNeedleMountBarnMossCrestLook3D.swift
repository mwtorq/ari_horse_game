import SceneKit
import UIKit

/// Soft HT SoftNeedleMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDEBlooms(on: root)
        addKDEStems(on: root)
        addKDELeaves(on: root)
        addKDEBees(on: root)
        addKDEDew(on: root)
        addKDEGrass(on: root)
        addKDEButterfly(on: root)
        addKDEStone(on: root)
        addKDESoil(on: root)
        addKDECloth(on: root)
        addKDEBase(on: root)
        addKDEShadow(on: root)
        polishSoftNeedleMountBarnMossCrestMaterials(on: root)
    }

    private static func addKDEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDEStems(on root: SCNNode) {
        if root.childNode(withName: "htKDEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDELeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDEBees(on root: SCNNode) {
        if root.childNode(withName: "htKDEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDEDew(on root: SCNNode) {
        if root.childNode(withName: "htKDEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDEGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDEStone(on root: SCNNode) {
        if root.childNode(withName: "htKDEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDESoil(on root: SCNNode) {
        if root.childNode(withName: "htKDESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDECloth(on root: SCNNode) {
        if root.childNode(withName: "htKDECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDEBase(on root: SCNNode) {
        if root.childNode(withName: "htKDEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDEShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedleMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
