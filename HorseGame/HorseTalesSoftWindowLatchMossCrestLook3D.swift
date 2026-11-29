import SceneKit
import UIKit

/// Soft HT SoftWindowLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindowLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZTBlooms(on: root)
        addDZTStems(on: root)
        addDZTLeaves(on: root)
        addDZTBees(on: root)
        addDZTDew(on: root)
        addDZTGrass(on: root)
        addDZTButterfly(on: root)
        addDZTStone(on: root)
        addDZTSoil(on: root)
        addDZTCloth(on: root)
        addDZTBase(on: root)
        addDZTShadow(on: root)
        polishSoftWindowLatchMossCrestMaterials(on: root)
    }

    private static func addDZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindowLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZTStems(on root: SCNNode) {
        if root.childNode(withName: "htDZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindowLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindowLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZTBees(on root: SCNNode) {
        if root.childNode(withName: "htDZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindowLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZTDew(on root: SCNNode) {
        if root.childNode(withName: "htDZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindowLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindowLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindowLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZTStone(on root: SCNNode) {
        if root.childNode(withName: "htDZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindowLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZTBase(on root: SCNNode) {
        if root.childNode(withName: "htDZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindowLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindowLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
