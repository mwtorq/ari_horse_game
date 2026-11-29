import SceneKit
import UIKit

/// Soft HT SoftHalterTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNDBlooms(on: root)
        addCNDStems(on: root)
        addCNDLeaves(on: root)
        addCNDBees(on: root)
        addCNDDew(on: root)
        addCNDGrass(on: root)
        addCNDButterfly(on: root)
        addCNDStone(on: root)
        addCNDSoil(on: root)
        addCNDCloth(on: root)
        addCNDBase(on: root)
        addCNDShadow(on: root)
        polishSoftHalterTwitchMossCrestMaterials(on: root)
    }

    private static func addCNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNDStems(on root: SCNNode) {
        if root.childNode(withName: "htCNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNDBees(on root: SCNNode) {
        if root.childNode(withName: "htCNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNDDew(on root: SCNNode) {
        if root.childNode(withName: "htCNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNDStone(on root: SCNNode) {
        if root.childNode(withName: "htCNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNDBase(on root: SCNNode) {
        if root.childNode(withName: "htCNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNDShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHalterTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
