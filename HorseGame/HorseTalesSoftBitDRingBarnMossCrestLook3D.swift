import SceneKit
import UIKit

/// Soft HT SoftBitDRingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitDRingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZEBlooms(on: root)
        addHZEStems(on: root)
        addHZELeaves(on: root)
        addHZEBees(on: root)
        addHZEDew(on: root)
        addHZEGrass(on: root)
        addHZEButterfly(on: root)
        addHZEStone(on: root)
        addHZESoil(on: root)
        addHZECloth(on: root)
        addHZEBase(on: root)
        addHZEShadow(on: root)
        polishSoftBitDRingBarnMossCrestMaterials(on: root)
    }

    private static func addHZEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitDRingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZEStems(on root: SCNNode) {
        if root.childNode(withName: "htHZEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitDRingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitDRingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZEBees(on root: SCNNode) {
        if root.childNode(withName: "htHZEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitDRingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZEDew(on root: SCNNode) {
        if root.childNode(withName: "htHZEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitDRingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitDRingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitDRingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZEStone(on root: SCNNode) {
        if root.childNode(withName: "htHZEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitDRingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZESoil(on root: SCNNode) {
        if root.childNode(withName: "htHZESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitDRingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZECloth(on root: SCNNode) {
        if root.childNode(withName: "htHZECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitDRingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZEBase(on root: SCNNode) {
        if root.childNode(withName: "htHZEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitDRingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZEShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBitDRingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitDRingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
