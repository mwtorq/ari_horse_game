import SceneKit
import UIKit

/// Soft HT SoftShockwaveBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShockwaveBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIABlooms(on: root)
        addGIAStems(on: root)
        addGIALeaves(on: root)
        addGIABees(on: root)
        addGIADew(on: root)
        addGIAGrass(on: root)
        addGIAButterfly(on: root)
        addGIAStone(on: root)
        addGIASoil(on: root)
        addGIACloth(on: root)
        addGIABase(on: root)
        addGIAShadow(on: root)
        polishSoftShockwaveBarnMossCrestMaterials(on: root)
    }

    private static func addGIABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShockwaveBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIAStems(on root: SCNNode) {
        if root.childNode(withName: "htGIAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShockwaveBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShockwaveBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIABees(on root: SCNNode) {
        if root.childNode(withName: "htGIABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShockwaveBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIADew(on root: SCNNode) {
        if root.childNode(withName: "htGIADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShockwaveBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShockwaveBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShockwaveBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIAStone(on root: SCNNode) {
        if root.childNode(withName: "htGIAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShockwaveBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIASoil(on root: SCNNode) {
        if root.childNode(withName: "htGIASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShockwaveBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIACloth(on root: SCNNode) {
        if root.childNode(withName: "htGIACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShockwaveBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIABase(on root: SCNNode) {
        if root.childNode(withName: "htGIABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShockwaveBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShockwaveBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShockwaveBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
