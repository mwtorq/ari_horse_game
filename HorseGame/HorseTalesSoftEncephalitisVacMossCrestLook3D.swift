import SceneKit
import UIKit

/// Soft HT SoftEncephalitisVacMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEncephalitisVacMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKVBlooms(on: root)
        addCKVStems(on: root)
        addCKVLeaves(on: root)
        addCKVBees(on: root)
        addCKVDew(on: root)
        addCKVGrass(on: root)
        addCKVButterfly(on: root)
        addCKVStone(on: root)
        addCKVSoil(on: root)
        addCKVCloth(on: root)
        addCKVBase(on: root)
        addCKVShadow(on: root)
        polishSoftEncephalitisVacMossCrestMaterials(on: root)
    }

    private static func addCKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEncephalitisVacMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKVStems(on root: SCNNode) {
        if root.childNode(withName: "htCKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEncephalitisVacMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEncephalitisVacMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKVBees(on root: SCNNode) {
        if root.childNode(withName: "htCKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEncephalitisVacMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKVDew(on root: SCNNode) {
        if root.childNode(withName: "htCKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEncephalitisVacMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEncephalitisVacMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEncephalitisVacMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKVStone(on root: SCNNode) {
        if root.childNode(withName: "htCKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEncephalitisVacMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEncephalitisVacMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEncephalitisVacMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKVBase(on root: SCNNode) {
        if root.childNode(withName: "htCKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEncephalitisVacMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEncephalitisVacMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEncephalitisVacMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
