import SceneKit
import UIKit

/// Soft HT SoftQuartzMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuartzMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEmwBlooms(on: root)
        addEmwStems(on: root)
        addEmwLeaves(on: root)
        addEmwBees(on: root)
        addEmwDew(on: root)
        addEmwGrass(on: root)
        addEmwButterfly(on: root)
        addEmwStone(on: root)
        addEmwSoil(on: root)
        addEmwCloth(on: root)
        addEmwBase(on: root)
        addEmwShadow(on: root)
        polishSoftQuartzMossCrestMaterials(on: root)
    }

    private static func addEmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuartzMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmwStems(on root: SCNNode) {
        if root.childNode(withName: "htEmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuartzMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuartzMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEmwBees(on root: SCNNode) {
        if root.childNode(withName: "htEmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuartzMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmwDew(on root: SCNNode) {
        if root.childNode(withName: "htEmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuartzMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuartzMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuartzMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEmwStone(on root: SCNNode) {
        if root.childNode(withName: "htEmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuartzMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuartzMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuartzMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmwBase(on root: SCNNode) {
        if root.childNode(withName: "htEmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuartzMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEmwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softQuartzMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuartzMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
