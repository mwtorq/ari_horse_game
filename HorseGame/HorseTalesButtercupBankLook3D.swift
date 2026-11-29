import SceneKit
import UIKit

/// Soft HT ButtercupBank accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesButtercupBankLook3D {

    static func applyAll(on root: SCNNode) {
        addButterBlooms(on: root)
        addButterStems(on: root)
        addButterLeaves(on: root)
        addButterBees(on: root)
        addButterDew(on: root)
        addButterGrass(on: root)
        addButterButterfly(on: root)
        addButterStone(on: root)
        addButterSoil(on: root)
        addButterCloth(on: root)
        addButterBase(on: root)
        addButterShadow(on: root)
        polishButtercupBankMaterials(on: root)
    }

    private static func addButterBlooms(on root: SCNNode) {
        if root.childNode(withName: "htButterBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.buttercupBankBloom(index: i)
            b.position = SCNVector3(p.x - 0.4 + Float(i % 4) * 0.12, 0.18, p.z - 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addButterStems(on root: SCNNode) {
        if root.childNode(withName: "htButterStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let s = GeometryKit3D.buttercupBankStem(index: i)
            s.position = SCNVector3(p.x - 0.4 + Float(i % 4) * 0.12, 0.08, p.z - 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addButterLeaves(on root: SCNNode) {
        if root.childNode(withName: "htButterLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.buttercupBankLeaf(index: i)
            l.position = SCNVector3(p.x - 0.45 + Float(i) * 0.12, 0.08, p.z - 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addButterBees(on root: SCNNode) {
        if root.childNode(withName: "htButterBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.buttercupBankBee(index: i)
            b.position = SCNVector3(p.x - 0.3 + Float(i) * 0.12, 0.3, p.z - 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addButterDew(on root: SCNNode) {
        if root.childNode(withName: "htButterDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.buttercupBankDew(index: i)
            d.position = SCNVector3(p.x - 0.38 + Float(i) * 0.08, 0.16, p.z - 0.48)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addButterGrass(on root: SCNNode) {
        if root.childNode(withName: "htButterGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.buttercupBankGrass(index: i)
            g.position = SCNVector3(p.x - 0.5 + Float(i) * 0.1, 0.1, p.z - 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addButterButterfly(on root: SCNNode) {
        if root.childNode(withName: "htButterButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.buttercupBankButterfly(index: i)
            b.position = SCNVector3(p.x - 0.25 + Float(i) * 0.2, 0.35, p.z - 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addButterStone(on root: SCNNode) {
        if root.childNode(withName: "htButterStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let s = GeometryKit3D.buttercupBankStone(index: i)
            s.position = SCNVector3(p.x - 0.55 + Float(i) * 0.18, 0.05, p.z - 0.4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addButterSoil(on root: SCNNode) {
        if root.childNode(withName: "htButterSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.buttercupBankSoil()
        s.position = SCNVector3(p.x - 0.25, 0.03, p.z - 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addButterCloth(on root: SCNNode) {
        if root.childNode(withName: "htButterCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.buttercupBankCloth()
        c.position = SCNVector3(p.x - 0.25, 0.04, p.z - 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addButterBase(on root: SCNNode) {
        if root.childNode(withName: "htButterBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.buttercupBankBase()
        b.position = SCNVector3(p.x - 0.25, 0.01, p.z - 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addButterShadow(on root: SCNNode) {
        if root.childNode(withName: "htButterShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htButterShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.buttercupBankShadow()
        sh.position = SCNVector3(p.x - 0.25, 0.005, p.z - 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishButtercupBankMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
