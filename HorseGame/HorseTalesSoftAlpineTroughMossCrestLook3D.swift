import SceneKit
import UIKit

/// Soft HT SoftAlpineTroughMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpineTroughMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQLBlooms(on: root)
        addAQLStems(on: root)
        addAQLLeaves(on: root)
        addAQLBees(on: root)
        addAQLDew(on: root)
        addAQLGrass(on: root)
        addAQLButterfly(on: root)
        addAQLStone(on: root)
        addAQLSoil(on: root)
        addAQLCloth(on: root)
        addAQLBase(on: root)
        addAQLShadow(on: root)
        polishSoftAlpineTroughMossCrestMaterials(on: root)
    }

    private static func addAQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpineTroughMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQLStems(on root: SCNNode) {
        if root.childNode(withName: "htAQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpineTroughMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpineTroughMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQLBees(on root: SCNNode) {
        if root.childNode(withName: "htAQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpineTroughMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQLDew(on root: SCNNode) {
        if root.childNode(withName: "htAQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpineTroughMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpineTroughMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpineTroughMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQLStone(on root: SCNNode) {
        if root.childNode(withName: "htAQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpineTroughMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlpineTroughMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlpineTroughMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQLBase(on root: SCNNode) {
        if root.childNode(withName: "htAQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlpineTroughMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlpineTroughMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpineTroughMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
