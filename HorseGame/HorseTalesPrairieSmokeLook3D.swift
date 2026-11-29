import SceneKit
import UIKit

/// Soft HT PrairieSmoke accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPrairieSmokeLook3D {

    static func applyAll(on root: SCNNode) {
        addPsmBlooms(on: root)
        addPsmStems(on: root)
        addPsmLeaves(on: root)
        addPsmBees(on: root)
        addPsmDew(on: root)
        addPsmGrass(on: root)
        addPsmButterfly(on: root)
        addPsmStone(on: root)
        addPsmSoil(on: root)
        addPsmCloth(on: root)
        addPsmBase(on: root)
        addPsmShadow(on: root)
        polishPrairieSmokeMaterials(on: root)
    }

    private static func addPsmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.prairieSmokeBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.14, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsmStems(on root: SCNNode) {
        if root.childNode(withName: "htPsmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.prairieSmokeStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.07, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.prairieSmokeLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.17, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsmBees(on root: SCNNode) {
        if root.childNode(withName: "htPsmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.prairieSmokeBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.24, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsmDew(on root: SCNNode) {
        if root.childNode(withName: "htPsmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.prairieSmokeDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.08, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsmGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.prairieSmokeGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.16, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.prairieSmokeButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.3, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsmStone(on root: SCNNode) {
        if root.childNode(withName: "htPsmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.prairieSmokeStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsmSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.prairieSmokeSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPsmCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.prairieSmokeCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPsmBase(on root: SCNNode) {
        if root.childNode(withName: "htPsmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.prairieSmokeBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPsmShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.prairieSmokeShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPrairieSmokeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
