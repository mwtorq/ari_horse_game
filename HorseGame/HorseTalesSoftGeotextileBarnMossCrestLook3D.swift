import SceneKit
import UIKit

/// Soft HT SoftGeotextileBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGeotextileBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYTBlooms(on: root)
        addFYTStems(on: root)
        addFYTLeaves(on: root)
        addFYTBees(on: root)
        addFYTDew(on: root)
        addFYTGrass(on: root)
        addFYTButterfly(on: root)
        addFYTStone(on: root)
        addFYTSoil(on: root)
        addFYTCloth(on: root)
        addFYTBase(on: root)
        addFYTShadow(on: root)
        polishSoftGeotextileBarnMossCrestMaterials(on: root)
    }

    private static func addFYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGeotextileBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYTStems(on root: SCNNode) {
        if root.childNode(withName: "htFYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGeotextileBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGeotextileBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYTBees(on root: SCNNode) {
        if root.childNode(withName: "htFYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGeotextileBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYTDew(on root: SCNNode) {
        if root.childNode(withName: "htFYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGeotextileBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGeotextileBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGeotextileBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYTStone(on root: SCNNode) {
        if root.childNode(withName: "htFYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGeotextileBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeotextileBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeotextileBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYTBase(on root: SCNNode) {
        if root.childNode(withName: "htFYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeotextileBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGeotextileBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGeotextileBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
