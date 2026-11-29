import SceneKit
import UIKit

/// Soft HT SoftKiteNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiteNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJVBlooms(on: root)
        addBJVStems(on: root)
        addBJVLeaves(on: root)
        addBJVBees(on: root)
        addBJVDew(on: root)
        addBJVGrass(on: root)
        addBJVButterfly(on: root)
        addBJVStone(on: root)
        addBJVSoil(on: root)
        addBJVCloth(on: root)
        addBJVBase(on: root)
        addBJVShadow(on: root)
        polishSoftKiteNestMossCrestMaterials(on: root)
    }

    private static func addBJVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiteNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJVStems(on root: SCNNode) {
        if root.childNode(withName: "htBJVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiteNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiteNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJVBees(on root: SCNNode) {
        if root.childNode(withName: "htBJVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiteNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJVDew(on root: SCNNode) {
        if root.childNode(withName: "htBJVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiteNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiteNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiteNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJVStone(on root: SCNNode) {
        if root.childNode(withName: "htBJVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiteNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKiteNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKiteNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJVBase(on root: SCNNode) {
        if root.childNode(withName: "htBJVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKiteNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softKiteNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiteNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
