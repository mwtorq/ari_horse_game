import SceneKit
import UIKit

/// Soft HT SoftImpulseSprinklerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpulseSprinklerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMZBlooms(on: root)
        addDMZStems(on: root)
        addDMZLeaves(on: root)
        addDMZBees(on: root)
        addDMZDew(on: root)
        addDMZGrass(on: root)
        addDMZButterfly(on: root)
        addDMZStone(on: root)
        addDMZSoil(on: root)
        addDMZCloth(on: root)
        addDMZBase(on: root)
        addDMZShadow(on: root)
        polishSoftImpulseSprinklerMossCrestMaterials(on: root)
    }

    private static func addDMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpulseSprinklerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMZStems(on root: SCNNode) {
        if root.childNode(withName: "htDMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpulseSprinklerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpulseSprinklerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMZBees(on root: SCNNode) {
        if root.childNode(withName: "htDMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpulseSprinklerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMZDew(on root: SCNNode) {
        if root.childNode(withName: "htDMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpulseSprinklerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpulseSprinklerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpulseSprinklerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMZStone(on root: SCNNode) {
        if root.childNode(withName: "htDMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpulseSprinklerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softImpulseSprinklerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softImpulseSprinklerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMZBase(on root: SCNNode) {
        if root.childNode(withName: "htDMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softImpulseSprinklerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMZShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softImpulseSprinklerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpulseSprinklerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
