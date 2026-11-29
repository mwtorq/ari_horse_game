import SceneKit
import UIKit

/// Soft HT SoftBeadRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeadRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVCBlooms(on: root)
        addEVCStems(on: root)
        addEVCLeaves(on: root)
        addEVCBees(on: root)
        addEVCDew(on: root)
        addEVCGrass(on: root)
        addEVCButterfly(on: root)
        addEVCStone(on: root)
        addEVCSoil(on: root)
        addEVCCloth(on: root)
        addEVCBase(on: root)
        addEVCShadow(on: root)
        polishSoftBeadRollerMossCrestMaterials(on: root)
    }

    private static func addEVCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeadRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVCStems(on root: SCNNode) {
        if root.childNode(withName: "htEVCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeadRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeadRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVCBees(on root: SCNNode) {
        if root.childNode(withName: "htEVCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeadRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVCDew(on root: SCNNode) {
        if root.childNode(withName: "htEVCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeadRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeadRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeadRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVCStone(on root: SCNNode) {
        if root.childNode(withName: "htEVCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeadRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVCBase(on root: SCNNode) {
        if root.childNode(withName: "htEVCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeadRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeadRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
