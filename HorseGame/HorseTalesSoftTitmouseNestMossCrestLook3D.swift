import SceneKit
import UIKit

/// Soft HT SoftTitmouseNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTitmouseNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSABlooms(on: root)
        addDSAStems(on: root)
        addDSALeaves(on: root)
        addDSABees(on: root)
        addDSADew(on: root)
        addDSAGrass(on: root)
        addDSAButterfly(on: root)
        addDSAStone(on: root)
        addDSASoil(on: root)
        addDSACloth(on: root)
        addDSABase(on: root)
        addDSAShadow(on: root)
        polishSoftTitmouseNestMossCrestMaterials(on: root)
    }

    private static func addDSABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTitmouseNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSAStems(on root: SCNNode) {
        if root.childNode(withName: "htDSAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTitmouseNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTitmouseNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSABees(on root: SCNNode) {
        if root.childNode(withName: "htDSABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTitmouseNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSADew(on root: SCNNode) {
        if root.childNode(withName: "htDSADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTitmouseNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTitmouseNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTitmouseNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSAStone(on root: SCNNode) {
        if root.childNode(withName: "htDSAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTitmouseNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSASoil(on root: SCNNode) {
        if root.childNode(withName: "htDSASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSACloth(on root: SCNNode) {
        if root.childNode(withName: "htDSACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSABase(on root: SCNNode) {
        if root.childNode(withName: "htDSABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitmouseNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTitmouseNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
