import SceneKit
import UIKit

/// Soft HT SoftSashBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISMBlooms(on: root)
        addISMStems(on: root)
        addISMLeaves(on: root)
        addISMBees(on: root)
        addISMDew(on: root)
        addISMGrass(on: root)
        addISMButterfly(on: root)
        addISMStone(on: root)
        addISMSoil(on: root)
        addISMCloth(on: root)
        addISMBase(on: root)
        addISMShadow(on: root)
        polishSoftSashBlueBarnMossCrestMaterials(on: root)
    }

    private static func addISMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISMStems(on root: SCNNode) {
        if root.childNode(withName: "htISMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISMBees(on root: SCNNode) {
        if root.childNode(withName: "htISMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISMDew(on root: SCNNode) {
        if root.childNode(withName: "htISMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISMGrass(on root: SCNNode) {
        if root.childNode(withName: "htISMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISMStone(on root: SCNNode) {
        if root.childNode(withName: "htISMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISMSoil(on root: SCNNode) {
        if root.childNode(withName: "htISMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISMCloth(on root: SCNNode) {
        if root.childNode(withName: "htISMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISMBase(on root: SCNNode) {
        if root.childNode(withName: "htISMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISMShadow(on root: SCNNode) {
        if root.childNode(withName: "htISMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
