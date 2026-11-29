import SceneKit
import UIKit

/// Soft HT SoftReedMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReedMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRedBlooms(on: root)
        addRedStems(on: root)
        addRedLeaves(on: root)
        addRedBees(on: root)
        addRedDew(on: root)
        addRedGrass(on: root)
        addRedButterfly(on: root)
        addRedStone(on: root)
        addRedSoil(on: root)
        addRedCloth(on: root)
        addRedBase(on: root)
        addRedShadow(on: root)
        polishSoftReedMeadowCrestMaterials(on: root)
    }

    private static func addRedBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRedBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softReedMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRedStems(on root: SCNNode) {
        if root.childNode(withName: "htRedStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softReedMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRedLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRedLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softReedMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRedBees(on root: SCNNode) {
        if root.childNode(withName: "htRedBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softReedMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRedDew(on root: SCNNode) {
        if root.childNode(withName: "htRedDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softReedMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRedGrass(on root: SCNNode) {
        if root.childNode(withName: "htRedGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softReedMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRedButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRedButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softReedMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRedStone(on root: SCNNode) {
        if root.childNode(withName: "htRedStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softReedMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRedSoil(on root: SCNNode) {
        if root.childNode(withName: "htRedSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReedMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRedCloth(on root: SCNNode) {
        if root.childNode(withName: "htRedCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReedMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRedBase(on root: SCNNode) {
        if root.childNode(withName: "htRedBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReedMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRedShadow(on root: SCNNode) {
        if root.childNode(withName: "htRedShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRedShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softReedMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReedMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
