import SceneKit
import UIKit

/// Soft HT SoftBandGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMABlooms(on: root)
        addKMAStems(on: root)
        addKMALeaves(on: root)
        addKMABees(on: root)
        addKMADew(on: root)
        addKMAGrass(on: root)
        addKMAButterfly(on: root)
        addKMAStone(on: root)
        addKMASoil(on: root)
        addKMACloth(on: root)
        addKMABase(on: root)
        addKMAShadow(on: root)
        polishSoftBandGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMAStems(on root: SCNNode) {
        if root.childNode(withName: "htKMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMABees(on root: SCNNode) {
        if root.childNode(withName: "htKMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMADew(on root: SCNNode) {
        if root.childNode(withName: "htKMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMAStone(on root: SCNNode) {
        if root.childNode(withName: "htKMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMASoil(on root: SCNNode) {
        if root.childNode(withName: "htKMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMACloth(on root: SCNNode) {
        if root.childNode(withName: "htKMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMABase(on root: SCNNode) {
        if root.childNode(withName: "htKMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
