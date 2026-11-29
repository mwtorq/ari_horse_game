import SceneKit
import UIKit

/// Soft HT SoftDryMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDmcBlooms(on: root)
        addDmcStems(on: root)
        addDmcLeaves(on: root)
        addDmcBees(on: root)
        addDmcDew(on: root)
        addDmcGrass(on: root)
        addDmcButterfly(on: root)
        addDmcStone(on: root)
        addDmcSoil(on: root)
        addDmcCloth(on: root)
        addDmcBase(on: root)
        addDmcShadow(on: root)
        polishSoftDryMeadowCrestMaterials(on: root)
    }

    private static func addDmcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDmcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmcStems(on root: SCNNode) {
        if root.childNode(withName: "htDmcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDmcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDmcBees(on root: SCNNode) {
        if root.childNode(withName: "htDmcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmcDew(on root: SCNNode) {
        if root.childNode(withName: "htDmcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDmcGrass(on root: SCNNode) {
        if root.childNode(withName: "htDmcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDmcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDmcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDmcStone(on root: SCNNode) {
        if root.childNode(withName: "htDmcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDmcSoil(on root: SCNNode) {
        if root.childNode(withName: "htDmcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmcCloth(on root: SCNNode) {
        if root.childNode(withName: "htDmcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmcBase(on root: SCNNode) {
        if root.childNode(withName: "htDmcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDmcShadow(on root: SCNNode) {
        if root.childNode(withName: "htDmcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDmcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDryMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
