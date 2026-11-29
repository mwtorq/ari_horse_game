import SceneKit
import UIKit

/// Soft HT HepaticaClump accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesHepaticaClumpLook3D {

    static func applyAll(on root: SCNNode) {
        addHpcBlooms(on: root)
        addHpcStems(on: root)
        addHpcLeaves(on: root)
        addHpcBees(on: root)
        addHpcDew(on: root)
        addHpcGrass(on: root)
        addHpcButterfly(on: root)
        addHpcStone(on: root)
        addHpcSoil(on: root)
        addHpcCloth(on: root)
        addHpcBase(on: root)
        addHpcShadow(on: root)
        polishHepaticaClumpMaterials(on: root)
    }

    private static func addHpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.hepaticaClumpBloom(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.08, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHpcStems(on root: SCNNode) {
        if root.childNode(withName: "htHpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.hepaticaClumpStem(index: i)
            st.position = SCNVector3(p.x + 0.7 + Float(i % 4) * 0.12, 0.04, p.z + -0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.hepaticaClumpLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6499999999999999 + Float(i) * 0.12, 0.11, p.z + -0.6000000000000001)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHpcBees(on root: SCNNode) {
        if root.childNode(withName: "htHpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.hepaticaClumpBee(index: i)
            b.position = SCNVector3(p.x + 0.7999999999999999 + Float(i) * 0.12, 0.16, p.z + -0.45000000000000007)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHpcDew(on root: SCNNode) {
        if root.childNode(withName: "htHpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.hepaticaClumpDew(index: i)
            d.position = SCNVector3(p.x + 0.75 + Float(i) * 0.08, 0.05, p.z + -0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htHpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.hepaticaClumpGrass(index: i)
            g.position = SCNVector3(p.x + 0.6 + Float(i) * 0.1, 0.1, p.z + -0.65)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.hepaticaClumpButterfly(index: i)
            b.position = SCNVector3(p.x + 0.85 + Float(i) * 0.2, 0.22, p.z + -0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHpcStone(on root: SCNNode) {
        if root.childNode(withName: "htHpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.hepaticaClumpStone(index: i)
            st.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.18, 0.05, p.z + -0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htHpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.hepaticaClumpSoil()
        so.position = SCNVector3(p.x + 0.85, 0.03, p.z + -0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addHpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htHpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.hepaticaClumpCloth()
        c.position = SCNVector3(p.x + 0.85, 0.04, p.z + -0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addHpcBase(on root: SCNNode) {
        if root.childNode(withName: "htHpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.hepaticaClumpBase()
        b.position = SCNVector3(p.x + 0.85, 0.01, p.z + -0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addHpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htHpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHpcShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.hepaticaClumpShadow()
        sh.position = SCNVector3(p.x + 0.85, 0.005, p.z + -0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishHepaticaClumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
