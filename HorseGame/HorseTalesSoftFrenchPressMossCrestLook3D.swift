import SceneKit
import UIKit

/// Soft HT SoftFrenchPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrenchPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWEBlooms(on: root)
        addDWEStems(on: root)
        addDWELeaves(on: root)
        addDWEBees(on: root)
        addDWEDew(on: root)
        addDWEGrass(on: root)
        addDWEButterfly(on: root)
        addDWEStone(on: root)
        addDWESoil(on: root)
        addDWECloth(on: root)
        addDWEBase(on: root)
        addDWEShadow(on: root)
        polishSoftFrenchPressMossCrestMaterials(on: root)
    }

    private static func addDWEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrenchPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWEStems(on root: SCNNode) {
        if root.childNode(withName: "htDWEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrenchPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrenchPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWEBees(on root: SCNNode) {
        if root.childNode(withName: "htDWEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrenchPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWEDew(on root: SCNNode) {
        if root.childNode(withName: "htDWEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrenchPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWEGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrenchPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrenchPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWEStone(on root: SCNNode) {
        if root.childNode(withName: "htDWEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrenchPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWESoil(on root: SCNNode) {
        if root.childNode(withName: "htDWESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWECloth(on root: SCNNode) {
        if root.childNode(withName: "htDWECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWEBase(on root: SCNNode) {
        if root.childNode(withName: "htDWEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWEShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFrenchPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrenchPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
