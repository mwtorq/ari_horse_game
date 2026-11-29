import SceneKit
import UIKit

/// Soft HT SoftPlaqueLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPlcBlooms(on: root)
        addPlcStems(on: root)
        addPlcLeaves(on: root)
        addPlcBees(on: root)
        addPlcDew(on: root)
        addPlcGrass(on: root)
        addPlcButterfly(on: root)
        addPlcStone(on: root)
        addPlcSoil(on: root)
        addPlcCloth(on: root)
        addPlcBase(on: root)
        addPlcShadow(on: root)
        polishSoftPlaqueLichenCrestMaterials(on: root)
    }

    private static func addPlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlcStems(on root: SCNNode) {
        if root.childNode(withName: "htPlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPlcBees(on root: SCNNode) {
        if root.childNode(withName: "htPlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlcDew(on root: SCNNode) {
        if root.childNode(withName: "htPlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htPlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPlcStone(on root: SCNNode) {
        if root.childNode(withName: "htPlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htPlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htPlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlcBase(on root: SCNNode) {
        if root.childNode(withName: "htPlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htPlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPlcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPlaqueLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
