import SceneKit
import UIKit

/// Soft HT SoftNapkinHolderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNapkinHolderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWMBlooms(on: root)
        addDWMStems(on: root)
        addDWMLeaves(on: root)
        addDWMBees(on: root)
        addDWMDew(on: root)
        addDWMGrass(on: root)
        addDWMButterfly(on: root)
        addDWMStone(on: root)
        addDWMSoil(on: root)
        addDWMCloth(on: root)
        addDWMBase(on: root)
        addDWMShadow(on: root)
        polishSoftNapkinHolderMossCrestMaterials(on: root)
    }

    private static func addDWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNapkinHolderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWMStems(on root: SCNNode) {
        if root.childNode(withName: "htDWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNapkinHolderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNapkinHolderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWMBees(on root: SCNNode) {
        if root.childNode(withName: "htDWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNapkinHolderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWMDew(on root: SCNNode) {
        if root.childNode(withName: "htDWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNapkinHolderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNapkinHolderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNapkinHolderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWMStone(on root: SCNNode) {
        if root.childNode(withName: "htDWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNapkinHolderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapkinHolderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapkinHolderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWMBase(on root: SCNNode) {
        if root.childNode(withName: "htDWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapkinHolderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapkinHolderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNapkinHolderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
