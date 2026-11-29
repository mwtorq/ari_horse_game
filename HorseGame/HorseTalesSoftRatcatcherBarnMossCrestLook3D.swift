import SceneKit
import UIKit

/// Soft HT SoftRatcatcherBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRatcatcherBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLBBlooms(on: root)
        addFLBStems(on: root)
        addFLBLeaves(on: root)
        addFLBBees(on: root)
        addFLBDew(on: root)
        addFLBGrass(on: root)
        addFLBButterfly(on: root)
        addFLBStone(on: root)
        addFLBSoil(on: root)
        addFLBCloth(on: root)
        addFLBBase(on: root)
        addFLBShadow(on: root)
        polishSoftRatcatcherBarnMossCrestMaterials(on: root)
    }

    private static func addFLBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRatcatcherBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLBStems(on root: SCNNode) {
        if root.childNode(withName: "htFLBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRatcatcherBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRatcatcherBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLBBees(on root: SCNNode) {
        if root.childNode(withName: "htFLBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRatcatcherBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLBDew(on root: SCNNode) {
        if root.childNode(withName: "htFLBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRatcatcherBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRatcatcherBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRatcatcherBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLBStone(on root: SCNNode) {
        if root.childNode(withName: "htFLBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRatcatcherBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRatcatcherBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRatcatcherBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLBBase(on root: SCNNode) {
        if root.childNode(withName: "htFLBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRatcatcherBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRatcatcherBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRatcatcherBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
