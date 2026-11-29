import SceneKit
import UIKit

/// Soft HT TomatoCage accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTomatoCageLook3D {

    static func applyAll(on root: SCNNode) {
        addTomBlooms(on: root)
        addTomStems(on: root)
        addTomLeaves(on: root)
        addTomBees(on: root)
        addTomDew(on: root)
        addTomGrass(on: root)
        addTomButterfly(on: root)
        addTomStone(on: root)
        addTomSoil(on: root)
        addTomCloth(on: root)
        addTomBase(on: root)
        addTomShadow(on: root)
        polishTomatoCageMaterials(on: root)
    }

    private static func addTomBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTomBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.tomatoCageBloom(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.28, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTomStems(on root: SCNNode) {
        if root.childNode(withName: "htTomStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let s = GeometryKit3D.tomatoCageStem(index: i)
            s.position = SCNVector3(p.x + -0.6 + Float(i % 4) * 0.12, 0.14, p.z + 0.8 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTomLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTomLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.tomatoCageLeaf(index: i)
            l.position = SCNVector3(p.x + -0.65 + Float(i) * 0.12, 0.08, p.z + 0.75)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTomBees(on root: SCNNode) {
        if root.childNode(withName: "htTomBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.tomatoCageBee(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i) * 0.12, 0.4, p.z + 0.9)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTomDew(on root: SCNNode) {
        if root.childNode(withName: "htTomDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.tomatoCageDew(index: i)
            d.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.08, 0.26, p.z + 0.8500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTomGrass(on root: SCNNode) {
        if root.childNode(withName: "htTomGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.tomatoCageGrass(index: i)
            g.position = SCNVector3(p.x + -0.7 + Float(i) * 0.1, 0.1, p.z + 0.7000000000000001)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTomButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTomButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.tomatoCageButterfly(index: i)
            b.position = SCNVector3(p.x + -0.44999999999999996 + Float(i) * 0.2, 0.46, p.z + 0.9500000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTomStone(on root: SCNNode) {
        if root.childNode(withName: "htTomStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.tomatoCageStone(index: i)
            s.position = SCNVector3(p.x + -0.75 + Float(i) * 0.18, 0.05, p.z + 0.9500000000000001)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTomSoil(on root: SCNNode) {
        if root.childNode(withName: "htTomSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.tomatoCageSoil()
        s.position = SCNVector3(p.x + -0.44999999999999996, 0.03, p.z + 0.8500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addTomCloth(on root: SCNNode) {
        if root.childNode(withName: "htTomCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.tomatoCageCloth()
        c.position = SCNVector3(p.x + -0.44999999999999996, 0.04, p.z + 0.8500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTomBase(on root: SCNNode) {
        if root.childNode(withName: "htTomBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.tomatoCageBase()
        b.position = SCNVector3(p.x + -0.44999999999999996, 0.01, p.z + 0.8500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTomShadow(on root: SCNNode) {
        if root.childNode(withName: "htTomShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTomShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.tomatoCageShadow()
        sh.position = SCNVector3(p.x + -0.44999999999999996, 0.005, p.z + 0.8500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTomatoCageMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
