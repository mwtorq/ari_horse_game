import SceneKit
import UIKit

/// Soft HT SoftNeedleBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCLBlooms(on: root)
        addKCLStems(on: root)
        addKCLLeaves(on: root)
        addKCLBees(on: root)
        addKCLDew(on: root)
        addKCLGrass(on: root)
        addKCLButterfly(on: root)
        addKCLStone(on: root)
        addKCLSoil(on: root)
        addKCLCloth(on: root)
        addKCLBase(on: root)
        addKCLShadow(on: root)
        polishSoftNeedleBagBarnMossCrestMaterials(on: root)
    }

    private static func addKCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCLStems(on root: SCNNode) {
        if root.childNode(withName: "htKCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCLBees(on root: SCNNode) {
        if root.childNode(withName: "htKCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCLDew(on root: SCNNode) {
        if root.childNode(withName: "htKCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCLStone(on root: SCNNode) {
        if root.childNode(withName: "htKCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCLBase(on root: SCNNode) {
        if root.childNode(withName: "htKCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softNeedleBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
