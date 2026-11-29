import SceneKit
import UIKit

/// Soft HT SoftEyeGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKEQBlooms(on: root)
        addKEQStems(on: root)
        addKEQLeaves(on: root)
        addKEQBees(on: root)
        addKEQDew(on: root)
        addKEQGrass(on: root)
        addKEQButterfly(on: root)
        addKEQStone(on: root)
        addKEQSoil(on: root)
        addKEQCloth(on: root)
        addKEQBase(on: root)
        addKEQShadow(on: root)
        polishSoftEyeGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKEQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKEQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEQStems(on root: SCNNode) {
        if root.childNode(withName: "htKEQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKEQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKEQBees(on root: SCNNode) {
        if root.childNode(withName: "htKEQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEQDew(on root: SCNNode) {
        if root.childNode(withName: "htKEQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKEQGrass(on root: SCNNode) {
        if root.childNode(withName: "htKEQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKEQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKEQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKEQStone(on root: SCNNode) {
        if root.childNode(withName: "htKEQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKEQSoil(on root: SCNNode) {
        if root.childNode(withName: "htKEQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEQCloth(on root: SCNNode) {
        if root.childNode(withName: "htKEQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEQBase(on root: SCNNode) {
        if root.childNode(withName: "htKEQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKEQShadow(on root: SCNNode) {
        if root.childNode(withName: "htKEQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKEQShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEyeGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
