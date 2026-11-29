import SceneKit
import UIKit

/// Soft HT SoftReinLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHUSBlooms(on: root)
        addHUSStems(on: root)
        addHUSLeaves(on: root)
        addHUSBees(on: root)
        addHUSDew(on: root)
        addHUSGrass(on: root)
        addHUSButterfly(on: root)
        addHUSStone(on: root)
        addHUSSoil(on: root)
        addHUSCloth(on: root)
        addHUSBase(on: root)
        addHUSShadow(on: root)
        polishSoftReinLabelMossCrestMaterials(on: root)
    }

    private static func addHUSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHUSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUSStems(on root: SCNNode) {
        if root.childNode(withName: "htHUSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHUSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHUSBees(on root: SCNNode) {
        if root.childNode(withName: "htHUSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUSDew(on root: SCNNode) {
        if root.childNode(withName: "htHUSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHUSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHUSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHUSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHUSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHUSStone(on root: SCNNode) {
        if root.childNode(withName: "htHUSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHUSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHUSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHUSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUSBase(on root: SCNNode) {
        if root.childNode(withName: "htHUSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHUSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHUSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHUSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softReinLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
