import SceneKit
import UIKit

/// Soft HT SoftPastureGroundBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureGroundBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZMBlooms(on: root)
        addGZMStems(on: root)
        addGZMLeaves(on: root)
        addGZMBees(on: root)
        addGZMDew(on: root)
        addGZMGrass(on: root)
        addGZMButterfly(on: root)
        addGZMStone(on: root)
        addGZMSoil(on: root)
        addGZMCloth(on: root)
        addGZMBase(on: root)
        addGZMShadow(on: root)
        polishSoftPastureGroundBarnMossCrestMaterials(on: root)
    }

    private static func addGZMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureGroundBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZMStems(on root: SCNNode) {
        if root.childNode(withName: "htGZMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureGroundBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureGroundBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZMBees(on root: SCNNode) {
        if root.childNode(withName: "htGZMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureGroundBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZMDew(on root: SCNNode) {
        if root.childNode(withName: "htGZMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureGroundBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureGroundBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureGroundBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZMStone(on root: SCNNode) {
        if root.childNode(withName: "htGZMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureGroundBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureGroundBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureGroundBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZMBase(on root: SCNNode) {
        if root.childNode(withName: "htGZMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureGroundBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPastureGroundBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureGroundBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
