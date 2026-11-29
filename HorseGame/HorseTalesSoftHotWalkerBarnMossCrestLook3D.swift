import SceneKit
import UIKit

/// Soft HT SoftHotWalkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHotWalkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIMBlooms(on: root)
        addGIMStems(on: root)
        addGIMLeaves(on: root)
        addGIMBees(on: root)
        addGIMDew(on: root)
        addGIMGrass(on: root)
        addGIMButterfly(on: root)
        addGIMStone(on: root)
        addGIMSoil(on: root)
        addGIMCloth(on: root)
        addGIMBase(on: root)
        addGIMShadow(on: root)
        polishSoftHotWalkerBarnMossCrestMaterials(on: root)
    }

    private static func addGIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHotWalkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIMStems(on root: SCNNode) {
        if root.childNode(withName: "htGIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHotWalkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHotWalkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIMBees(on root: SCNNode) {
        if root.childNode(withName: "htGIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHotWalkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIMDew(on root: SCNNode) {
        if root.childNode(withName: "htGIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHotWalkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHotWalkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHotWalkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIMStone(on root: SCNNode) {
        if root.childNode(withName: "htGIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHotWalkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHotWalkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHotWalkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIMBase(on root: SCNNode) {
        if root.childNode(withName: "htGIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHotWalkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHotWalkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHotWalkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
