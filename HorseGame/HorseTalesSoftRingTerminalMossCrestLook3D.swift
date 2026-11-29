import SceneKit
import UIKit

/// Soft HT SoftRingTerminalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRingTerminalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEDBlooms(on: root)
        addEEDStems(on: root)
        addEEDLeaves(on: root)
        addEEDBees(on: root)
        addEEDDew(on: root)
        addEEDGrass(on: root)
        addEEDButterfly(on: root)
        addEEDStone(on: root)
        addEEDSoil(on: root)
        addEEDCloth(on: root)
        addEEDBase(on: root)
        addEEDShadow(on: root)
        polishSoftRingTerminalMossCrestMaterials(on: root)
    }

    private static func addEEDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRingTerminalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEDStems(on root: SCNNode) {
        if root.childNode(withName: "htEEDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRingTerminalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRingTerminalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEDBees(on root: SCNNode) {
        if root.childNode(withName: "htEEDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRingTerminalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEDDew(on root: SCNNode) {
        if root.childNode(withName: "htEEDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRingTerminalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRingTerminalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRingTerminalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEDStone(on root: SCNNode) {
        if root.childNode(withName: "htEEDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRingTerminalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRingTerminalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRingTerminalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEDBase(on root: SCNNode) {
        if root.childNode(withName: "htEEDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRingTerminalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRingTerminalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRingTerminalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
