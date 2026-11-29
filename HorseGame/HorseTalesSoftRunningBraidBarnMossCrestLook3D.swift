import SceneKit
import UIKit

/// Soft HT SoftRunningBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRunningBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSMBlooms(on: root)
        addFSMStems(on: root)
        addFSMLeaves(on: root)
        addFSMBees(on: root)
        addFSMDew(on: root)
        addFSMGrass(on: root)
        addFSMButterfly(on: root)
        addFSMStone(on: root)
        addFSMSoil(on: root)
        addFSMCloth(on: root)
        addFSMBase(on: root)
        addFSMShadow(on: root)
        polishSoftRunningBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRunningBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSMStems(on root: SCNNode) {
        if root.childNode(withName: "htFSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRunningBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRunningBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSMBees(on root: SCNNode) {
        if root.childNode(withName: "htFSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRunningBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSMDew(on root: SCNNode) {
        if root.childNode(withName: "htFSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRunningBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRunningBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRunningBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSMStone(on root: SCNNode) {
        if root.childNode(withName: "htFSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRunningBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRunningBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRunningBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSMBase(on root: SCNNode) {
        if root.childNode(withName: "htFSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRunningBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRunningBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRunningBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
