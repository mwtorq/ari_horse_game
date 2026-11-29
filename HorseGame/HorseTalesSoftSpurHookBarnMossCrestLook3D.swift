import SceneKit
import UIKit

/// Soft HT SoftSpurHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBNBlooms(on: root)
        addIBNStems(on: root)
        addIBNLeaves(on: root)
        addIBNBees(on: root)
        addIBNDew(on: root)
        addIBNGrass(on: root)
        addIBNButterfly(on: root)
        addIBNStone(on: root)
        addIBNSoil(on: root)
        addIBNCloth(on: root)
        addIBNBase(on: root)
        addIBNShadow(on: root)
        polishSoftSpurHookBarnMossCrestMaterials(on: root)
    }

    private static func addIBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBNStems(on root: SCNNode) {
        if root.childNode(withName: "htIBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBNBees(on root: SCNNode) {
        if root.childNode(withName: "htIBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBNDew(on root: SCNNode) {
        if root.childNode(withName: "htIBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBNStone(on root: SCNNode) {
        if root.childNode(withName: "htIBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBNBase(on root: SCNNode) {
        if root.childNode(withName: "htIBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpurHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
