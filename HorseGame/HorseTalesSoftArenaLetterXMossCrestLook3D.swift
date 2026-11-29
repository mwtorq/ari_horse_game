import SceneKit
import UIKit

/// Soft HT SoftArenaLetterXMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterXMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNCBlooms(on: root)
        addFNCStems(on: root)
        addFNCLeaves(on: root)
        addFNCBees(on: root)
        addFNCDew(on: root)
        addFNCGrass(on: root)
        addFNCButterfly(on: root)
        addFNCStone(on: root)
        addFNCSoil(on: root)
        addFNCCloth(on: root)
        addFNCBase(on: root)
        addFNCShadow(on: root)
        polishSoftArenaLetterXMossCrestMaterials(on: root)
    }

    private static func addFNCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterXMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNCStems(on root: SCNNode) {
        if root.childNode(withName: "htFNCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterXMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterXMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNCBees(on root: SCNNode) {
        if root.childNode(withName: "htFNCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterXMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNCDew(on root: SCNNode) {
        if root.childNode(withName: "htFNCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterXMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterXMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterXMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNCStone(on root: SCNNode) {
        if root.childNode(withName: "htFNCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterXMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterXMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterXMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNCBase(on root: SCNNode) {
        if root.childNode(withName: "htFNCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterXMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softArenaLetterXMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterXMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
