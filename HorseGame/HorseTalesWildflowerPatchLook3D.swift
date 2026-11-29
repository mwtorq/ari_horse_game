import SceneKit
import UIKit

/// Soft HT WildflowerPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWildflowerPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addWildBlooms(on: root)
        addWildStems(on: root)
        addWildLeaves(on: root)
        addWildBees(on: root)
        addWildButterflies(on: root)
        addWildRocks(on: root)
        addWildSoil(on: root)
        addWildDew(on: root)
        addWildGrass(on: root)
        addWildCloth(on: root)
        addWildBase(on: root)
        addWildShadow(on: root)
        polishWildflowerPatchMaterials(on: root)
    }

    private static func addWildBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWildBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.wildflowerBloom(index: i)
            b.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.15, 0.25, p.z + 0.2 + Float(i / 4) * 0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addWildStems(on root: SCNNode) {
        if root.childNode(withName: "htWildStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let s = GeometryKit3D.wildflowerStem(index: i)
            s.position = SCNVector3(p.x + 0.3 + Float(i % 4) * 0.15, 0.12, p.z + 0.2 + Float(i / 4) * 0.2)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addWildLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWildLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.wildflowerLeaf(index: i)
            l.position = SCNVector3(p.x + 0.25 + Float(i) * 0.15, 0.1, p.z + 0.15)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addWildBees(on root: SCNNode) {
        if root.childNode(withName: "htWildBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.wildflowerBee(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.15, 0.4 + Float(i) * 0.05, p.z + 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addWildButterflies(on root: SCNNode) {
        if root.childNode(withName: "htWildButterflies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildButterflies"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.wildflowerButterfly(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i) * 0.2, 0.45, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addWildRocks(on root: SCNNode) {
        if root.childNode(withName: "htWildRocks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildRocks"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let r = GeometryKit3D.wildflowerRock(index: i)
            r.position = SCNVector3(p.x + 0.2 + Float(i) * 0.25, 0.06, p.z + 0.45)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addWildSoil(on root: SCNNode) {
        if root.childNode(withName: "htWildSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let s = GeometryKit3D.wildflowerSoil()
        s.position = SCNVector3(p.x + 0.5, 0.03, p.z + 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addWildDew(on root: SCNNode) {
        if root.childNode(withName: "htWildDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.wildflowerDew(index: i)
            d.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.3, p.z + 0.25)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addWildGrass(on root: SCNNode) {
        if root.childNode(withName: "htWildGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.wildflowerGrass(index: i)
            g.position = SCNVector3(p.x + 0.25 + Float(i) * 0.12, 0.12, p.z + 0.1)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addWildCloth(on root: SCNNode) {
        if root.childNode(withName: "htWildCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.wildflowerCloth()
        c.position = SCNVector3(p.x + 0.5, 0.04, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addWildBase(on root: SCNNode) {
        if root.childNode(withName: "htWildBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.wildflowerBase()
        b.position = SCNVector3(p.x + 0.5, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addWildShadow(on root: SCNNode) {
        if root.childNode(withName: "htWildShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWildShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.wildflowerShadow()
        sh.position = SCNVector3(p.x + 0.5, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishWildflowerPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
