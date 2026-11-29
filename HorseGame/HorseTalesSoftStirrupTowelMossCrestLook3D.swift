import SceneKit
import UIKit

/// Soft HT SoftStirrupTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWVBlooms(on: root)
        addHWVStems(on: root)
        addHWVLeaves(on: root)
        addHWVBees(on: root)
        addHWVDew(on: root)
        addHWVGrass(on: root)
        addHWVButterfly(on: root)
        addHWVStone(on: root)
        addHWVSoil(on: root)
        addHWVCloth(on: root)
        addHWVBase(on: root)
        addHWVShadow(on: root)
        polishSoftStirrupTowelMossCrestMaterials(on: root)
    }

    private static func addHWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWVStems(on root: SCNNode) {
        if root.childNode(withName: "htHWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWVBees(on root: SCNNode) {
        if root.childNode(withName: "htHWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWVDew(on root: SCNNode) {
        if root.childNode(withName: "htHWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWVStone(on root: SCNNode) {
        if root.childNode(withName: "htHWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWVBase(on root: SCNNode) {
        if root.childNode(withName: "htHWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStirrupTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
