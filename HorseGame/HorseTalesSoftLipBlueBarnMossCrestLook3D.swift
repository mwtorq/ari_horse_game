import SceneKit
import UIKit

/// Soft HT SoftLipBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKXBlooms(on: root)
        addKKXStems(on: root)
        addKKXLeaves(on: root)
        addKKXBees(on: root)
        addKKXDew(on: root)
        addKKXGrass(on: root)
        addKKXButterfly(on: root)
        addKKXStone(on: root)
        addKKXSoil(on: root)
        addKKXCloth(on: root)
        addKKXBase(on: root)
        addKKXShadow(on: root)
        polishSoftLipBlueBarnMossCrestMaterials(on: root)
    }

    private static func addKKXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKXStems(on root: SCNNode) {
        if root.childNode(withName: "htKKXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKXBees(on root: SCNNode) {
        if root.childNode(withName: "htKKXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKXDew(on root: SCNNode) {
        if root.childNode(withName: "htKKXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKXStone(on root: SCNNode) {
        if root.childNode(withName: "htKKXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKXBase(on root: SCNNode) {
        if root.childNode(withName: "htKKXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKXShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLipBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
