import SceneKit
import UIKit

/// Soft HT SoftCliffSwallowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCliffSwallowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHMBlooms(on: root)
        addBHMStems(on: root)
        addBHMLeaves(on: root)
        addBHMBees(on: root)
        addBHMDew(on: root)
        addBHMGrass(on: root)
        addBHMButterfly(on: root)
        addBHMStone(on: root)
        addBHMSoil(on: root)
        addBHMCloth(on: root)
        addBHMBase(on: root)
        addBHMShadow(on: root)
        polishSoftCliffSwallowMossCrestMaterials(on: root)
    }

    private static func addBHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCliffSwallowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHMStems(on root: SCNNode) {
        if root.childNode(withName: "htBHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCliffSwallowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCliffSwallowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHMBees(on root: SCNNode) {
        if root.childNode(withName: "htBHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCliffSwallowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHMDew(on root: SCNNode) {
        if root.childNode(withName: "htBHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCliffSwallowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCliffSwallowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCliffSwallowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHMStone(on root: SCNNode) {
        if root.childNode(withName: "htBHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCliffSwallowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffSwallowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffSwallowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHMBase(on root: SCNNode) {
        if root.childNode(withName: "htBHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffSwallowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCliffSwallowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCliffSwallowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
