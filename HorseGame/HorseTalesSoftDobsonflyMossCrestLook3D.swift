import SceneKit
import UIKit

/// Soft HT SoftDobsonflyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDobsonflyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNbpBlooms(on: root)
        addNbpStems(on: root)
        addNbpLeaves(on: root)
        addNbpBees(on: root)
        addNbpDew(on: root)
        addNbpGrass(on: root)
        addNbpButterfly(on: root)
        addNbpStone(on: root)
        addNbpSoil(on: root)
        addNbpCloth(on: root)
        addNbpBase(on: root)
        addNbpShadow(on: root)
        polishSoftDobsonflyMossCrestMaterials(on: root)
    }

    private static func addNbpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNbpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDobsonflyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbpStems(on root: SCNNode) {
        if root.childNode(withName: "htNbpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDobsonflyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNbpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDobsonflyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNbpBees(on root: SCNNode) {
        if root.childNode(withName: "htNbpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDobsonflyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbpDew(on root: SCNNode) {
        if root.childNode(withName: "htNbpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDobsonflyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNbpGrass(on root: SCNNode) {
        if root.childNode(withName: "htNbpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDobsonflyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNbpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNbpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDobsonflyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNbpStone(on root: SCNNode) {
        if root.childNode(withName: "htNbpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDobsonflyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNbpSoil(on root: SCNNode) {
        if root.childNode(withName: "htNbpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDobsonflyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbpCloth(on root: SCNNode) {
        if root.childNode(withName: "htNbpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDobsonflyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbpBase(on root: SCNNode) {
        if root.childNode(withName: "htNbpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDobsonflyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNbpShadow(on root: SCNNode) {
        if root.childNode(withName: "htNbpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNbpShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDobsonflyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDobsonflyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
