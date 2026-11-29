import SceneKit
import UIKit

/// Soft HT SoftHameTerretMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHameTerretMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXVBlooms(on: root)
        addBXVStems(on: root)
        addBXVLeaves(on: root)
        addBXVBees(on: root)
        addBXVDew(on: root)
        addBXVGrass(on: root)
        addBXVButterfly(on: root)
        addBXVStone(on: root)
        addBXVSoil(on: root)
        addBXVCloth(on: root)
        addBXVBase(on: root)
        addBXVShadow(on: root)
        polishSoftHameTerretMossCrestMaterials(on: root)
    }

    private static func addBXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHameTerretMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXVStems(on root: SCNNode) {
        if root.childNode(withName: "htBXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHameTerretMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHameTerretMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXVBees(on root: SCNNode) {
        if root.childNode(withName: "htBXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHameTerretMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXVDew(on root: SCNNode) {
        if root.childNode(withName: "htBXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHameTerretMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHameTerretMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHameTerretMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXVStone(on root: SCNNode) {
        if root.childNode(withName: "htBXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHameTerretMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHameTerretMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHameTerretMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXVBase(on root: SCNNode) {
        if root.childNode(withName: "htBXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHameTerretMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHameTerretMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHameTerretMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
