import SceneKit
import UIKit

/// Soft HT SoftScrubPlaneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrubPlaneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDCOBlooms(on: root)
        addDCOStems(on: root)
        addDCOLeaves(on: root)
        addDCOBees(on: root)
        addDCODew(on: root)
        addDCOGrass(on: root)
        addDCOButterfly(on: root)
        addDCOStone(on: root)
        addDCOSoil(on: root)
        addDCOCloth(on: root)
        addDCOBase(on: root)
        addDCOShadow(on: root)
        polishSoftScrubPlaneMossCrestMaterials(on: root)
    }

    private static func addDCOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDCOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrubPlaneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCOStems(on root: SCNNode) {
        if root.childNode(withName: "htDCOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrubPlaneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDCOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrubPlaneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDCOBees(on root: SCNNode) {
        if root.childNode(withName: "htDCOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrubPlaneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCODew(on root: SCNNode) {
        if root.childNode(withName: "htDCODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrubPlaneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDCOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDCOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrubPlaneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDCOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDCOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrubPlaneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDCOStone(on root: SCNNode) {
        if root.childNode(withName: "htDCOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrubPlaneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDCOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDCOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrubPlaneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDCOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrubPlaneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCOBase(on root: SCNNode) {
        if root.childNode(withName: "htDCOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrubPlaneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDCOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDCOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDCOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScrubPlaneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrubPlaneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
