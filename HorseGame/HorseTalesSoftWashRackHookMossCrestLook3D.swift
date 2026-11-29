import SceneKit
import UIKit

/// Soft HT SoftWashRackHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFNBlooms(on: root)
        addHFNStems(on: root)
        addHFNLeaves(on: root)
        addHFNBees(on: root)
        addHFNDew(on: root)
        addHFNGrass(on: root)
        addHFNButterfly(on: root)
        addHFNStone(on: root)
        addHFNSoil(on: root)
        addHFNCloth(on: root)
        addHFNBase(on: root)
        addHFNShadow(on: root)
        polishSoftWashRackHookMossCrestMaterials(on: root)
    }

    private static func addHFNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFNStems(on root: SCNNode) {
        if root.childNode(withName: "htHFNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFNBees(on root: SCNNode) {
        if root.childNode(withName: "htHFNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFNDew(on root: SCNNode) {
        if root.childNode(withName: "htHFNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFNStone(on root: SCNNode) {
        if root.childNode(withName: "htHFNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFNBase(on root: SCNNode) {
        if root.childNode(withName: "htHFNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWashRackHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
