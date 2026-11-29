import SceneKit
import UIKit

/// Soft HT JasmineVine accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesJasmineVineLook3D {

    static func applyAll(on root: SCNNode) {
        addJasBlooms(on: root)
        addJasStems(on: root)
        addJasLeaves(on: root)
        addJasBees(on: root)
        addJasDew(on: root)
        addJasGrass(on: root)
        addJasButterfly(on: root)
        addJasStone(on: root)
        addJasSoil(on: root)
        addJasCloth(on: root)
        addJasBase(on: root)
        addJasShadow(on: root)
        polishJasmineVineMaterials(on: root)
    }

    private static func addJasBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJasBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.jasmineVineBloom(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.28, p.z + 0.2 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJasStems(on root: SCNNode) {
        if root.childNode(withName: "htJasStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let s = GeometryKit3D.jasmineVineStem(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.14, p.z + 0.2 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addJasLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJasLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.jasmineVineLeaf(index: i)
            l.position = SCNVector3(p.x + 0.95 + Float(i) * 0.12, 0.1, p.z + 0.15000000000000002)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJasBees(on root: SCNNode) {
        if root.childNode(withName: "htJasBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.jasmineVineBee(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i) * 0.12, 0.42, p.z + 0.30000000000000004)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJasDew(on root: SCNNode) {
        if root.childNode(withName: "htJasDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.jasmineVineDew(index: i)
            d.position = SCNVector3(p.x + 1.05 + Float(i) * 0.08, 0.22, p.z + 0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJasGrass(on root: SCNNode) {
        if root.childNode(withName: "htJasGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.jasmineVineGrass(index: i)
            g.position = SCNVector3(p.x + 0.9 + Float(i) * 0.1, 0.1, p.z + 0.1)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJasButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJasButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.jasmineVineButterfly(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.2, 0.48, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJasStone(on root: SCNNode) {
        if root.childNode(withName: "htJasStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let s = GeometryKit3D.jasmineVineStone(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.18, 0.05, p.z + 0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addJasSoil(on root: SCNNode) {
        if root.childNode(withName: "htJasSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasSoil"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.jasmineVineSoil()
        s.position = SCNVector3(p.x + 1.15, 0.03, p.z + 0.25)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addJasCloth(on root: SCNNode) {
        if root.childNode(withName: "htJasCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasCloth"
        let p = WorldCoords3D.place(.house)
        let c = GeometryKit3D.jasmineVineCloth()
        c.position = SCNVector3(p.x + 1.15, 0.04, p.z + 0.25)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addJasBase(on root: SCNNode) {
        if root.childNode(withName: "htJasBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.jasmineVineBase()
        b.position = SCNVector3(p.x + 1.15, 0.01, p.z + 0.25)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addJasShadow(on root: SCNNode) {
        if root.childNode(withName: "htJasShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJasShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.jasmineVineShadow()
        sh.position = SCNVector3(p.x + 1.15, 0.005, p.z + 0.25)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishJasmineVineMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
