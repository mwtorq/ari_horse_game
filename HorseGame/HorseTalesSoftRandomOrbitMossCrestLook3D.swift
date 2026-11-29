import SceneKit
import UIKit

/// Soft HT SoftRandomOrbitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRandomOrbitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJABlooms(on: root)
        addDJAStems(on: root)
        addDJALeaves(on: root)
        addDJABees(on: root)
        addDJADew(on: root)
        addDJAGrass(on: root)
        addDJAButterfly(on: root)
        addDJAStone(on: root)
        addDJASoil(on: root)
        addDJACloth(on: root)
        addDJABase(on: root)
        addDJAShadow(on: root)
        polishSoftRandomOrbitMossCrestMaterials(on: root)
    }

    private static func addDJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRandomOrbitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJAStems(on root: SCNNode) {
        if root.childNode(withName: "htDJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRandomOrbitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRandomOrbitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJABees(on root: SCNNode) {
        if root.childNode(withName: "htDJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRandomOrbitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJADew(on root: SCNNode) {
        if root.childNode(withName: "htDJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRandomOrbitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRandomOrbitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRandomOrbitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJAStone(on root: SCNNode) {
        if root.childNode(withName: "htDJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRandomOrbitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJASoil(on root: SCNNode) {
        if root.childNode(withName: "htDJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRandomOrbitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJACloth(on root: SCNNode) {
        if root.childNode(withName: "htDJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRandomOrbitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJABase(on root: SCNNode) {
        if root.childNode(withName: "htDJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRandomOrbitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRandomOrbitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRandomOrbitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
