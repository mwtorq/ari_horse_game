import SceneKit
import UIKit

/// Soft HT SoftRodPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJMBlooms(on: root)
        addKJMStems(on: root)
        addKJMLeaves(on: root)
        addKJMBees(on: root)
        addKJMDew(on: root)
        addKJMGrass(on: root)
        addKJMButterfly(on: root)
        addKJMStone(on: root)
        addKJMSoil(on: root)
        addKJMCloth(on: root)
        addKJMBase(on: root)
        addKJMShadow(on: root)
        polishSoftRodPinBarnMossCrestMaterials(on: root)
    }

    private static func addKJMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJMStems(on root: SCNNode) {
        if root.childNode(withName: "htKJMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJMBees(on root: SCNNode) {
        if root.childNode(withName: "htKJMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJMDew(on root: SCNNode) {
        if root.childNode(withName: "htKJMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJMStone(on root: SCNNode) {
        if root.childNode(withName: "htKJMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJMBase(on root: SCNNode) {
        if root.childNode(withName: "htKJMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
