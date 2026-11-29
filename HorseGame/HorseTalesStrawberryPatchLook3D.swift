import SceneKit
import UIKit

/// Soft HT StrawberryPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesStrawberryPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addStrBlooms(on: root)
        addStrStems(on: root)
        addStrLeaves(on: root)
        addStrBees(on: root)
        addStrDew(on: root)
        addStrGrass(on: root)
        addStrButterfly(on: root)
        addStrStone(on: root)
        addStrSoil(on: root)
        addStrCloth(on: root)
        addStrBase(on: root)
        addStrShadow(on: root)
        polishStrawberryPatchMaterials(on: root)
    }

    private static func addStrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htStrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.strawberryPatchBloom(index: i)
            b.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStrStems(on root: SCNNode) {
        if root.childNode(withName: "htStrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.strawberryPatchStem(index: i)
            s.position = SCNVector3(p.x + 1.2 + Float(i % 4) * 0.12, 0.05, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addStrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htStrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.strawberryPatchLeaf(index: i)
            l.position = SCNVector3(p.x + 1.15 + Float(i) * 0.12, 0.08, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addStrBees(on root: SCNNode) {
        if root.childNode(withName: "htStrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.strawberryPatchBee(index: i)
            b.position = SCNVector3(p.x + 1.3 + Float(i) * 0.12, 0.22, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStrDew(on root: SCNNode) {
        if root.childNode(withName: "htStrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.strawberryPatchDew(index: i)
            d.position = SCNVector3(p.x + 1.25 + Float(i) * 0.08, 0.08, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addStrGrass(on root: SCNNode) {
        if root.childNode(withName: "htStrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.strawberryPatchGrass(index: i)
            g.position = SCNVector3(p.x + 1.0999999999999999 + Float(i) * 0.1, 0.1, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addStrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htStrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.strawberryPatchButterfly(index: i)
            b.position = SCNVector3(p.x + 1.3499999999999999 + Float(i) * 0.2, 0.28, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addStrStone(on root: SCNNode) {
        if root.childNode(withName: "htStrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.strawberryPatchStone(index: i)
            s.position = SCNVector3(p.x + 1.05 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addStrSoil(on root: SCNNode) {
        if root.childNode(withName: "htStrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.strawberryPatchSoil()
        s.position = SCNVector3(p.x + 1.3499999999999999, 0.03, p.z + 0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addStrCloth(on root: SCNNode) {
        if root.childNode(withName: "htStrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.strawberryPatchCloth()
        c.position = SCNVector3(p.x + 1.3499999999999999, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addStrBase(on root: SCNNode) {
        if root.childNode(withName: "htStrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.strawberryPatchBase()
        b.position = SCNVector3(p.x + 1.3499999999999999, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addStrShadow(on root: SCNNode) {
        if root.childNode(withName: "htStrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htStrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.strawberryPatchShadow()
        sh.position = SCNVector3(p.x + 1.3499999999999999, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishStrawberryPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
