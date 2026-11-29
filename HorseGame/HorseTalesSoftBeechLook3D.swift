import SceneKit
import UIKit

/// Soft HT SoftBeech accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechLook3D {

    static func applyAll(on root: SCNNode) {
        addSbeBlooms(on: root)
        addSbeStems(on: root)
        addSbeLeaves(on: root)
        addSbeBees(on: root)
        addSbeDew(on: root)
        addSbeGrass(on: root)
        addSbeButterfly(on: root)
        addSbeStone(on: root)
        addSbeSoil(on: root)
        addSbeCloth(on: root)
        addSbeBase(on: root)
        addSbeShadow(on: root)
        polishSoftBeechMaterials(on: root)
    }

    private static func addSbeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbeStems(on root: SCNNode) {
        if root.childNode(withName: "htSbeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbeBees(on root: SCNNode) {
        if root.childNode(withName: "htSbeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbeDew(on root: SCNNode) {
        if root.childNode(withName: "htSbeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbeStone(on root: SCNNode) {
        if root.childNode(withName: "htSbeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeSoil"
        let p = WorldCoords3D.place(.forest)
        let so = GeometryKit3D.softBeechSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSbeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.softBeechCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSbeBase(on root: SCNNode) {
        if root.childNode(withName: "htSbeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.softBeechBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSbeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbeShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.softBeechShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSoftBeechMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
