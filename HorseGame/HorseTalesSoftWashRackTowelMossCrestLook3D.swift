import SceneKit
import UIKit

/// Soft HT SoftWashRackTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFLBlooms(on: root)
        addHFLStems(on: root)
        addHFLLeaves(on: root)
        addHFLBees(on: root)
        addHFLDew(on: root)
        addHFLGrass(on: root)
        addHFLButterfly(on: root)
        addHFLStone(on: root)
        addHFLSoil(on: root)
        addHFLCloth(on: root)
        addHFLBase(on: root)
        addHFLShadow(on: root)
        polishSoftWashRackTowelMossCrestMaterials(on: root)
    }

    private static func addHFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFLStems(on root: SCNNode) {
        if root.childNode(withName: "htHFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFLBees(on root: SCNNode) {
        if root.childNode(withName: "htHFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFLDew(on root: SCNNode) {
        if root.childNode(withName: "htHFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFLStone(on root: SCNNode) {
        if root.childNode(withName: "htHFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFLBase(on root: SCNNode) {
        if root.childNode(withName: "htHFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWashRackTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
