import SceneKit
import UIKit

/// Soft HT SoftRadishRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRadishRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIXBlooms(on: root)
        addAIXStems(on: root)
        addAIXLeaves(on: root)
        addAIXBees(on: root)
        addAIXDew(on: root)
        addAIXGrass(on: root)
        addAIXButterfly(on: root)
        addAIXStone(on: root)
        addAIXSoil(on: root)
        addAIXCloth(on: root)
        addAIXBase(on: root)
        addAIXShadow(on: root)
        polishSoftRadishRowMossCrestMaterials(on: root)
    }

    private static func addAIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRadishRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIXStems(on root: SCNNode) {
        if root.childNode(withName: "htAIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRadishRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRadishRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIXBees(on root: SCNNode) {
        if root.childNode(withName: "htAIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRadishRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIXDew(on root: SCNNode) {
        if root.childNode(withName: "htAIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRadishRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRadishRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRadishRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIXStone(on root: SCNNode) {
        if root.childNode(withName: "htAIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRadishRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRadishRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRadishRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIXBase(on root: SCNNode) {
        if root.childNode(withName: "htAIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRadishRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRadishRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRadishRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
