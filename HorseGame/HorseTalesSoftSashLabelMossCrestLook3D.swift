import SceneKit
import UIKit

/// Soft HT SoftSashLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISYBlooms(on: root)
        addISYStems(on: root)
        addISYLeaves(on: root)
        addISYBees(on: root)
        addISYDew(on: root)
        addISYGrass(on: root)
        addISYButterfly(on: root)
        addISYStone(on: root)
        addISYSoil(on: root)
        addISYCloth(on: root)
        addISYBase(on: root)
        addISYShadow(on: root)
        polishSoftSashLabelMossCrestMaterials(on: root)
    }

    private static func addISYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISYStems(on root: SCNNode) {
        if root.childNode(withName: "htISYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISYBees(on root: SCNNode) {
        if root.childNode(withName: "htISYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISYDew(on root: SCNNode) {
        if root.childNode(withName: "htISYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISYGrass(on root: SCNNode) {
        if root.childNode(withName: "htISYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISYStone(on root: SCNNode) {
        if root.childNode(withName: "htISYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISYSoil(on root: SCNNode) {
        if root.childNode(withName: "htISYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISYCloth(on root: SCNNode) {
        if root.childNode(withName: "htISYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISYBase(on root: SCNNode) {
        if root.childNode(withName: "htISYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISYShadow(on root: SCNNode) {
        if root.childNode(withName: "htISYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
