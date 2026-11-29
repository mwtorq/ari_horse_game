import SceneKit
import UIKit

/// Soft HT SoftCreamerPitcherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCreamerPitcherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUYBlooms(on: root)
        addDUYStems(on: root)
        addDUYLeaves(on: root)
        addDUYBees(on: root)
        addDUYDew(on: root)
        addDUYGrass(on: root)
        addDUYButterfly(on: root)
        addDUYStone(on: root)
        addDUYSoil(on: root)
        addDUYCloth(on: root)
        addDUYBase(on: root)
        addDUYShadow(on: root)
        polishSoftCreamerPitcherMossCrestMaterials(on: root)
    }

    private static func addDUYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCreamerPitcherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUYStems(on root: SCNNode) {
        if root.childNode(withName: "htDUYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCreamerPitcherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCreamerPitcherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUYBees(on root: SCNNode) {
        if root.childNode(withName: "htDUYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCreamerPitcherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUYDew(on root: SCNNode) {
        if root.childNode(withName: "htDUYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCreamerPitcherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCreamerPitcherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCreamerPitcherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUYStone(on root: SCNNode) {
        if root.childNode(withName: "htDUYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCreamerPitcherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreamerPitcherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreamerPitcherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUYBase(on root: SCNNode) {
        if root.childNode(withName: "htDUYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreamerPitcherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCreamerPitcherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCreamerPitcherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
