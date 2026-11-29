import SceneKit
import UIKit

/// Soft HT SoftPaintStrainerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaintStrainerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDICBlooms(on: root)
        addDICStems(on: root)
        addDICLeaves(on: root)
        addDICBees(on: root)
        addDICDew(on: root)
        addDICGrass(on: root)
        addDICButterfly(on: root)
        addDICStone(on: root)
        addDICSoil(on: root)
        addDICCloth(on: root)
        addDICBase(on: root)
        addDICShadow(on: root)
        polishSoftPaintStrainerMossCrestMaterials(on: root)
    }

    private static func addDICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaintStrainerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDICStems(on root: SCNNode) {
        if root.childNode(withName: "htDICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaintStrainerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaintStrainerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDICBees(on root: SCNNode) {
        if root.childNode(withName: "htDICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaintStrainerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDICDew(on root: SCNNode) {
        if root.childNode(withName: "htDICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaintStrainerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDICGrass(on root: SCNNode) {
        if root.childNode(withName: "htDICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaintStrainerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaintStrainerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDICStone(on root: SCNNode) {
        if root.childNode(withName: "htDICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaintStrainerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDICSoil(on root: SCNNode) {
        if root.childNode(withName: "htDICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintStrainerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDICCloth(on root: SCNNode) {
        if root.childNode(withName: "htDICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintStrainerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDICBase(on root: SCNNode) {
        if root.childNode(withName: "htDICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintStrainerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDICShadow(on root: SCNNode) {
        if root.childNode(withName: "htDICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDICShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaintStrainerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaintStrainerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
