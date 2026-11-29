import SceneKit
import UIKit

/// Soft HT SoftBarnGFCIOutletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnGFCIOutletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPWBlooms(on: root)
        addGPWStems(on: root)
        addGPWLeaves(on: root)
        addGPWBees(on: root)
        addGPWDew(on: root)
        addGPWGrass(on: root)
        addGPWButterfly(on: root)
        addGPWStone(on: root)
        addGPWSoil(on: root)
        addGPWCloth(on: root)
        addGPWBase(on: root)
        addGPWShadow(on: root)
        polishSoftBarnGFCIOutletMossCrestMaterials(on: root)
    }

    private static func addGPWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnGFCIOutletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPWStems(on root: SCNNode) {
        if root.childNode(withName: "htGPWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnGFCIOutletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnGFCIOutletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPWBees(on root: SCNNode) {
        if root.childNode(withName: "htGPWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnGFCIOutletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPWDew(on root: SCNNode) {
        if root.childNode(withName: "htGPWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnGFCIOutletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnGFCIOutletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnGFCIOutletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPWStone(on root: SCNNode) {
        if root.childNode(withName: "htGPWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnGFCIOutletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnGFCIOutletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnGFCIOutletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPWBase(on root: SCNNode) {
        if root.childNode(withName: "htGPWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnGFCIOutletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBarnGFCIOutletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnGFCIOutletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
