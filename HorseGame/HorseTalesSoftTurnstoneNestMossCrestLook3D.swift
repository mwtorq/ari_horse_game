import SceneKit
import UIKit

/// Soft HT SoftTurnstoneNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurnstoneNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMLBlooms(on: root)
        addBMLStems(on: root)
        addBMLLeaves(on: root)
        addBMLBees(on: root)
        addBMLDew(on: root)
        addBMLGrass(on: root)
        addBMLButterfly(on: root)
        addBMLStone(on: root)
        addBMLSoil(on: root)
        addBMLCloth(on: root)
        addBMLBase(on: root)
        addBMLShadow(on: root)
        polishSoftTurnstoneNestMossCrestMaterials(on: root)
    }

    private static func addBMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurnstoneNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMLStems(on root: SCNNode) {
        if root.childNode(withName: "htBMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurnstoneNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurnstoneNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMLBees(on root: SCNNode) {
        if root.childNode(withName: "htBMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurnstoneNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMLDew(on root: SCNNode) {
        if root.childNode(withName: "htBMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurnstoneNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurnstoneNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurnstoneNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMLStone(on root: SCNNode) {
        if root.childNode(withName: "htBMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurnstoneNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurnstoneNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurnstoneNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMLBase(on root: SCNNode) {
        if root.childNode(withName: "htBMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurnstoneNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTurnstoneNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurnstoneNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
