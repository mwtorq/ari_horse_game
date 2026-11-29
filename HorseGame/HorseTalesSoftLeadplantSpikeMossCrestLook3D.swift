import SceneKit
import UIKit

/// Soft HT SoftLeadplantSpikeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadplantSpikeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAACBlooms(on: root)
        addAACStems(on: root)
        addAACLeaves(on: root)
        addAACBees(on: root)
        addAACDew(on: root)
        addAACGrass(on: root)
        addAACButterfly(on: root)
        addAACStone(on: root)
        addAACSoil(on: root)
        addAACCloth(on: root)
        addAACBase(on: root)
        addAACShadow(on: root)
        polishSoftLeadplantSpikeMossCrestMaterials(on: root)
    }

    private static func addAACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadplantSpikeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAACStems(on root: SCNNode) {
        if root.childNode(withName: "htAACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadplantSpikeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadplantSpikeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAACBees(on root: SCNNode) {
        if root.childNode(withName: "htAACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadplantSpikeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAACDew(on root: SCNNode) {
        if root.childNode(withName: "htAACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadplantSpikeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAACGrass(on root: SCNNode) {
        if root.childNode(withName: "htAACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadplantSpikeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadplantSpikeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAACStone(on root: SCNNode) {
        if root.childNode(withName: "htAACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadplantSpikeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAACSoil(on root: SCNNode) {
        if root.childNode(withName: "htAACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantSpikeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAACCloth(on root: SCNNode) {
        if root.childNode(withName: "htAACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantSpikeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAACBase(on root: SCNNode) {
        if root.childNode(withName: "htAACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantSpikeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAACShadow(on root: SCNNode) {
        if root.childNode(withName: "htAACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAACShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadplantSpikeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadplantSpikeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
