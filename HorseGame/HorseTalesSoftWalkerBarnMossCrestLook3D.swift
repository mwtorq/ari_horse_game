import SceneKit
import UIKit

/// Soft HT SoftWalkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWalkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGILBlooms(on: root)
        addGILStems(on: root)
        addGILLeaves(on: root)
        addGILBees(on: root)
        addGILDew(on: root)
        addGILGrass(on: root)
        addGILButterfly(on: root)
        addGILStone(on: root)
        addGILSoil(on: root)
        addGILCloth(on: root)
        addGILBase(on: root)
        addGILShadow(on: root)
        polishSoftWalkerBarnMossCrestMaterials(on: root)
    }

    private static func addGILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWalkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGILStems(on root: SCNNode) {
        if root.childNode(withName: "htGILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWalkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWalkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGILBees(on root: SCNNode) {
        if root.childNode(withName: "htGILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWalkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGILDew(on root: SCNNode) {
        if root.childNode(withName: "htGILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWalkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGILGrass(on root: SCNNode) {
        if root.childNode(withName: "htGILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWalkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWalkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGILStone(on root: SCNNode) {
        if root.childNode(withName: "htGILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWalkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGILSoil(on root: SCNNode) {
        if root.childNode(withName: "htGILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGILCloth(on root: SCNNode) {
        if root.childNode(withName: "htGILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGILBase(on root: SCNNode) {
        if root.childNode(withName: "htGILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGILShadow(on root: SCNNode) {
        if root.childNode(withName: "htGILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGILShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWalkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWalkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
