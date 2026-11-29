import SceneKit
import UIKit

/// Soft HT SoftPurpleMartinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPurpleMartinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHCBlooms(on: root)
        addBHCStems(on: root)
        addBHCLeaves(on: root)
        addBHCBees(on: root)
        addBHCDew(on: root)
        addBHCGrass(on: root)
        addBHCButterfly(on: root)
        addBHCStone(on: root)
        addBHCSoil(on: root)
        addBHCCloth(on: root)
        addBHCBase(on: root)
        addBHCShadow(on: root)
        polishSoftPurpleMartinMossCrestMaterials(on: root)
    }

    private static func addBHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPurpleMartinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHCStems(on root: SCNNode) {
        if root.childNode(withName: "htBHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPurpleMartinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPurpleMartinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHCBees(on root: SCNNode) {
        if root.childNode(withName: "htBHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPurpleMartinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHCDew(on root: SCNNode) {
        if root.childNode(withName: "htBHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPurpleMartinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPurpleMartinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPurpleMartinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHCStone(on root: SCNNode) {
        if root.childNode(withName: "htBHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPurpleMartinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleMartinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleMartinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHCBase(on root: SCNNode) {
        if root.childNode(withName: "htBHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleMartinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHCShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPurpleMartinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPurpleMartinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
