import SceneKit
import UIKit

/// Soft HT DaylilyClump accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDaylilyClumpLook3D {

    static func applyAll(on root: SCNNode) {
        addDlcBlooms(on: root)
        addDlcStems(on: root)
        addDlcLeaves(on: root)
        addDlcBees(on: root)
        addDlcDew(on: root)
        addDlcGrass(on: root)
        addDlcButterfly(on: root)
        addDlcStone(on: root)
        addDlcSoil(on: root)
        addDlcCloth(on: root)
        addDlcBase(on: root)
        addDlcShadow(on: root)
        polishDaylilyClumpMaterials(on: root)
    }

    private static func addDlcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDlcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.daylilyClumpBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.2, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlcStems(on root: SCNNode) {
        if root.childNode(withName: "htDlcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.daylilyClumpStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.1, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDlcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.daylilyClumpLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.23, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDlcBees(on root: SCNNode) {
        if root.childNode(withName: "htDlcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.daylilyClumpBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.3, p.z + -0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlcDew(on root: SCNNode) {
        if root.childNode(withName: "htDlcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.daylilyClumpDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.12, p.z + -0.35000000000000003)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDlcGrass(on root: SCNNode) {
        if root.childNode(withName: "htDlcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.daylilyClumpGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.22, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDlcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDlcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.daylilyClumpButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.36, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDlcStone(on root: SCNNode) {
        if root.childNode(withName: "htDlcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.daylilyClumpStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDlcSoil(on root: SCNNode) {
        if root.childNode(withName: "htDlcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.daylilyClumpSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.35000000000000003)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addDlcCloth(on root: SCNNode) {
        if root.childNode(withName: "htDlcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.daylilyClumpCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.35000000000000003)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addDlcBase(on root: SCNNode) {
        if root.childNode(withName: "htDlcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.daylilyClumpBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.35000000000000003)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addDlcShadow(on root: SCNNode) {
        if root.childNode(withName: "htDlcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDlcShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.daylilyClumpShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.35000000000000003)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishDaylilyClumpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
