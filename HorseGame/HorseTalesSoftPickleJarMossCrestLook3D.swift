import SceneKit
import UIKit

/// Soft HT SoftPickleJarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPickleJarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUPBlooms(on: root)
        addDUPStems(on: root)
        addDUPLeaves(on: root)
        addDUPBees(on: root)
        addDUPDew(on: root)
        addDUPGrass(on: root)
        addDUPButterfly(on: root)
        addDUPStone(on: root)
        addDUPSoil(on: root)
        addDUPCloth(on: root)
        addDUPBase(on: root)
        addDUPShadow(on: root)
        polishSoftPickleJarMossCrestMaterials(on: root)
    }

    private static func addDUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPickleJarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUPStems(on root: SCNNode) {
        if root.childNode(withName: "htDUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPickleJarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPickleJarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUPBees(on root: SCNNode) {
        if root.childNode(withName: "htDUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPickleJarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUPDew(on root: SCNNode) {
        if root.childNode(withName: "htDUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPickleJarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPickleJarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPickleJarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUPStone(on root: SCNNode) {
        if root.childNode(withName: "htDUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPickleJarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPickleJarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPickleJarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUPBase(on root: SCNNode) {
        if root.childNode(withName: "htDUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPickleJarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPickleJarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPickleJarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
