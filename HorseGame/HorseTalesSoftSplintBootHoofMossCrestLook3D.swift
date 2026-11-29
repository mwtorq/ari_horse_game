import SceneKit
import UIKit

/// Soft HT SoftSplintBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSplintBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBQBlooms(on: root)
        addFBQStems(on: root)
        addFBQLeaves(on: root)
        addFBQBees(on: root)
        addFBQDew(on: root)
        addFBQGrass(on: root)
        addFBQButterfly(on: root)
        addFBQStone(on: root)
        addFBQSoil(on: root)
        addFBQCloth(on: root)
        addFBQBase(on: root)
        addFBQShadow(on: root)
        polishSoftSplintBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSplintBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBQStems(on root: SCNNode) {
        if root.childNode(withName: "htFBQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSplintBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSplintBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBQBees(on root: SCNNode) {
        if root.childNode(withName: "htFBQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSplintBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBQDew(on root: SCNNode) {
        if root.childNode(withName: "htFBQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSplintBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSplintBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSplintBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBQStone(on root: SCNNode) {
        if root.childNode(withName: "htFBQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSplintBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplintBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplintBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBQBase(on root: SCNNode) {
        if root.childNode(withName: "htFBQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplintBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSplintBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSplintBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
