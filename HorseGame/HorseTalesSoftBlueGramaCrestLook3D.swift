import SceneKit
import UIKit

/// Soft HT SoftBlueGramaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueGramaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTppBlooms(on: root)
        addTppStems(on: root)
        addTppLeaves(on: root)
        addTppBees(on: root)
        addTppDew(on: root)
        addTppGrass(on: root)
        addTppButterfly(on: root)
        addTppStone(on: root)
        addTppSoil(on: root)
        addTppCloth(on: root)
        addTppBase(on: root)
        addTppShadow(on: root)
        polishSoftBlueGramaCrestMaterials(on: root)
    }

    private static func addTppBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTppBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueGramaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTppStems(on root: SCNNode) {
        if root.childNode(withName: "htTppStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueGramaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTppLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTppLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueGramaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTppBees(on root: SCNNode) {
        if root.childNode(withName: "htTppBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueGramaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTppDew(on root: SCNNode) {
        if root.childNode(withName: "htTppDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueGramaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTppGrass(on root: SCNNode) {
        if root.childNode(withName: "htTppGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueGramaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTppButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTppButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueGramaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTppStone(on root: SCNNode) {
        if root.childNode(withName: "htTppStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueGramaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTppSoil(on root: SCNNode) {
        if root.childNode(withName: "htTppSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGramaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTppCloth(on root: SCNNode) {
        if root.childNode(withName: "htTppCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGramaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTppBase(on root: SCNNode) {
        if root.childNode(withName: "htTppBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGramaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTppShadow(on root: SCNNode) {
        if root.childNode(withName: "htTppShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTppShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlueGramaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueGramaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
