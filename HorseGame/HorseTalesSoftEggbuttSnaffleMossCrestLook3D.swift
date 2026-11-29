import SceneKit
import UIKit

/// Soft HT SoftEggbuttSnaffleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggbuttSnaffleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHYBlooms(on: root)
        addFHYStems(on: root)
        addFHYLeaves(on: root)
        addFHYBees(on: root)
        addFHYDew(on: root)
        addFHYGrass(on: root)
        addFHYButterfly(on: root)
        addFHYStone(on: root)
        addFHYSoil(on: root)
        addFHYCloth(on: root)
        addFHYBase(on: root)
        addFHYShadow(on: root)
        polishSoftEggbuttSnaffleMossCrestMaterials(on: root)
    }

    private static func addFHYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggbuttSnaffleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHYStems(on root: SCNNode) {
        if root.childNode(withName: "htFHYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggbuttSnaffleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggbuttSnaffleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHYBees(on root: SCNNode) {
        if root.childNode(withName: "htFHYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggbuttSnaffleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHYDew(on root: SCNNode) {
        if root.childNode(withName: "htFHYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggbuttSnaffleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggbuttSnaffleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggbuttSnaffleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHYStone(on root: SCNNode) {
        if root.childNode(withName: "htFHYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggbuttSnaffleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEggbuttSnaffleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEggbuttSnaffleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHYBase(on root: SCNNode) {
        if root.childNode(withName: "htFHYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEggbuttSnaffleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEggbuttSnaffleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggbuttSnaffleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
