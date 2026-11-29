import SceneKit
import UIKit

/// Soft HT SoftSandPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAREBlooms(on: root)
        addAREStems(on: root)
        addARELeaves(on: root)
        addAREBees(on: root)
        addAREDew(on: root)
        addAREGrass(on: root)
        addAREButterfly(on: root)
        addAREStone(on: root)
        addARESoil(on: root)
        addARECloth(on: root)
        addAREBase(on: root)
        addAREShadow(on: root)
        polishSoftSandPathMossCrestMaterials(on: root)
    }

    private static func addAREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAREStems(on root: SCNNode) {
        if root.childNode(withName: "htAREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARELeaves(on root: SCNNode) {
        if root.childNode(withName: "htARELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARELeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAREBees(on root: SCNNode) {
        if root.childNode(withName: "htAREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAREDew(on root: SCNNode) {
        if root.childNode(withName: "htAREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAREGrass(on root: SCNNode) {
        if root.childNode(withName: "htAREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAREStone(on root: SCNNode) {
        if root.childNode(withName: "htAREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARESoil(on root: SCNNode) {
        if root.childNode(withName: "htARESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARESoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARECloth(on root: SCNNode) {
        if root.childNode(withName: "htARECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARECloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAREBase(on root: SCNNode) {
        if root.childNode(withName: "htAREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAREShadow(on root: SCNNode) {
        if root.childNode(withName: "htAREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAREShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSandPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
