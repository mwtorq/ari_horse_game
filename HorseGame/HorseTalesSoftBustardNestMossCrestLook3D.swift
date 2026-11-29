import SceneKit
import UIKit

/// Soft HT SoftBustardNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBustardNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMTBlooms(on: root)
        addBMTStems(on: root)
        addBMTLeaves(on: root)
        addBMTBees(on: root)
        addBMTDew(on: root)
        addBMTGrass(on: root)
        addBMTButterfly(on: root)
        addBMTStone(on: root)
        addBMTSoil(on: root)
        addBMTCloth(on: root)
        addBMTBase(on: root)
        addBMTShadow(on: root)
        polishSoftBustardNestMossCrestMaterials(on: root)
    }

    private static func addBMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBustardNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMTStems(on root: SCNNode) {
        if root.childNode(withName: "htBMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBustardNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBustardNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMTBees(on root: SCNNode) {
        if root.childNode(withName: "htBMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBustardNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMTDew(on root: SCNNode) {
        if root.childNode(withName: "htBMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBustardNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBustardNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBustardNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMTStone(on root: SCNNode) {
        if root.childNode(withName: "htBMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBustardNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBustardNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBustardNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMTBase(on root: SCNNode) {
        if root.childNode(withName: "htBMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBustardNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBustardNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBustardNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
