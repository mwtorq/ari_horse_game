import SceneKit
import UIKit

/// Soft HT SoftEagleAerieMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEagleAerieMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJTBlooms(on: root)
        addBJTStems(on: root)
        addBJTLeaves(on: root)
        addBJTBees(on: root)
        addBJTDew(on: root)
        addBJTGrass(on: root)
        addBJTButterfly(on: root)
        addBJTStone(on: root)
        addBJTSoil(on: root)
        addBJTCloth(on: root)
        addBJTBase(on: root)
        addBJTShadow(on: root)
        polishSoftEagleAerieMossCrestMaterials(on: root)
    }

    private static func addBJTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEagleAerieMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJTStems(on root: SCNNode) {
        if root.childNode(withName: "htBJTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEagleAerieMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEagleAerieMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJTBees(on root: SCNNode) {
        if root.childNode(withName: "htBJTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEagleAerieMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJTDew(on root: SCNNode) {
        if root.childNode(withName: "htBJTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEagleAerieMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEagleAerieMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEagleAerieMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJTStone(on root: SCNNode) {
        if root.childNode(withName: "htBJTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEagleAerieMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEagleAerieMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEagleAerieMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJTBase(on root: SCNNode) {
        if root.childNode(withName: "htBJTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEagleAerieMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEagleAerieMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEagleAerieMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
