import SceneKit
import UIKit

/// Soft HT SoftFenceSpikeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceSpikeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVXBlooms(on: root)
        addGVXStems(on: root)
        addGVXLeaves(on: root)
        addGVXBees(on: root)
        addGVXDew(on: root)
        addGVXGrass(on: root)
        addGVXButterfly(on: root)
        addGVXStone(on: root)
        addGVXSoil(on: root)
        addGVXCloth(on: root)
        addGVXBase(on: root)
        addGVXShadow(on: root)
        polishSoftFenceSpikeBarnMossCrestMaterials(on: root)
    }

    private static func addGVXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceSpikeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVXStems(on root: SCNNode) {
        if root.childNode(withName: "htGVXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceSpikeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceSpikeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVXBees(on root: SCNNode) {
        if root.childNode(withName: "htGVXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceSpikeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVXDew(on root: SCNNode) {
        if root.childNode(withName: "htGVXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceSpikeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceSpikeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceSpikeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVXStone(on root: SCNNode) {
        if root.childNode(withName: "htGVXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceSpikeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceSpikeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceSpikeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVXBase(on root: SCNNode) {
        if root.childNode(withName: "htGVXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceSpikeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softFenceSpikeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceSpikeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
