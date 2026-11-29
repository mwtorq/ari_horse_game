import SceneKit
import UIKit

/// Soft HT SoftCarrotRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarrotRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIZBlooms(on: root)
        addAIZStems(on: root)
        addAIZLeaves(on: root)
        addAIZBees(on: root)
        addAIZDew(on: root)
        addAIZGrass(on: root)
        addAIZButterfly(on: root)
        addAIZStone(on: root)
        addAIZSoil(on: root)
        addAIZCloth(on: root)
        addAIZBase(on: root)
        addAIZShadow(on: root)
        polishSoftCarrotRowMossCrestMaterials(on: root)
    }

    private static func addAIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarrotRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIZStems(on root: SCNNode) {
        if root.childNode(withName: "htAIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarrotRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarrotRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIZBees(on root: SCNNode) {
        if root.childNode(withName: "htAIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarrotRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIZDew(on root: SCNNode) {
        if root.childNode(withName: "htAIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarrotRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarrotRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarrotRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIZStone(on root: SCNNode) {
        if root.childNode(withName: "htAIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarrotRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIZBase(on root: SCNNode) {
        if root.childNode(withName: "htAIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCarrotRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarrotRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
