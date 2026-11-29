import SceneKit
import UIKit

/// Soft HT SoftBootHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRNBlooms(on: root)
        addFRNStems(on: root)
        addFRNLeaves(on: root)
        addFRNBees(on: root)
        addFRNDew(on: root)
        addFRNGrass(on: root)
        addFRNButterfly(on: root)
        addFRNStone(on: root)
        addFRNSoil(on: root)
        addFRNCloth(on: root)
        addFRNBase(on: root)
        addFRNShadow(on: root)
        polishSoftBootHookBarnMossCrestMaterials(on: root)
    }

    private static func addFRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRNStems(on root: SCNNode) {
        if root.childNode(withName: "htFRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRNBees(on root: SCNNode) {
        if root.childNode(withName: "htFRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRNDew(on root: SCNNode) {
        if root.childNode(withName: "htFRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRNStone(on root: SCNNode) {
        if root.childNode(withName: "htFRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRNBase(on root: SCNNode) {
        if root.childNode(withName: "htFRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
