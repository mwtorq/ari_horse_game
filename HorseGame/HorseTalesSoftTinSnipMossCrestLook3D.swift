import SceneKit
import UIKit

/// Soft HT SoftTinSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTinSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVMBlooms(on: root)
        addEVMStems(on: root)
        addEVMLeaves(on: root)
        addEVMBees(on: root)
        addEVMDew(on: root)
        addEVMGrass(on: root)
        addEVMButterfly(on: root)
        addEVMStone(on: root)
        addEVMSoil(on: root)
        addEVMCloth(on: root)
        addEVMBase(on: root)
        addEVMShadow(on: root)
        polishSoftTinSnipMossCrestMaterials(on: root)
    }

    private static func addEVMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTinSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVMStems(on root: SCNNode) {
        if root.childNode(withName: "htEVMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTinSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTinSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVMBees(on root: SCNNode) {
        if root.childNode(withName: "htEVMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTinSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVMDew(on root: SCNNode) {
        if root.childNode(withName: "htEVMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTinSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTinSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTinSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVMStone(on root: SCNNode) {
        if root.childNode(withName: "htEVMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTinSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTinSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTinSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVMBase(on root: SCNNode) {
        if root.childNode(withName: "htEVMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTinSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTinSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTinSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
