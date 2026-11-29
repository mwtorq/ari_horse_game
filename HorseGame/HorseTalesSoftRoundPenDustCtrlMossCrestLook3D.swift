import SceneKit
import UIKit

/// Soft HT SoftRoundPenDustCtrlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRoundPenDustCtrlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHCOBlooms(on: root)
        addHCOStems(on: root)
        addHCOLeaves(on: root)
        addHCOBees(on: root)
        addHCODew(on: root)
        addHCOGrass(on: root)
        addHCOButterfly(on: root)
        addHCOStone(on: root)
        addHCOSoil(on: root)
        addHCOCloth(on: root)
        addHCOBase(on: root)
        addHCOShadow(on: root)
        polishSoftRoundPenDustCtrlMossCrestMaterials(on: root)
    }

    private static func addHCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRoundPenDustCtrlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCOStems(on root: SCNNode) {
        if root.childNode(withName: "htHCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRoundPenDustCtrlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRoundPenDustCtrlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHCOBees(on root: SCNNode) {
        if root.childNode(withName: "htHCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRoundPenDustCtrlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCODew(on root: SCNNode) {
        if root.childNode(withName: "htHCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRoundPenDustCtrlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRoundPenDustCtrlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRoundPenDustCtrlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHCOStone(on root: SCNNode) {
        if root.childNode(withName: "htHCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRoundPenDustCtrlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenDustCtrlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenDustCtrlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCOBase(on root: SCNNode) {
        if root.childNode(withName: "htHCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenDustCtrlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHCOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRoundPenDustCtrlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRoundPenDustCtrlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
