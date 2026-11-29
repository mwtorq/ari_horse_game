import SceneKit
import UIKit

/// Soft HT SoftAluminumPlateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAluminumPlateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFWBlooms(on: root)
        addCFWStems(on: root)
        addCFWLeaves(on: root)
        addCFWBees(on: root)
        addCFWDew(on: root)
        addCFWGrass(on: root)
        addCFWButterfly(on: root)
        addCFWStone(on: root)
        addCFWSoil(on: root)
        addCFWCloth(on: root)
        addCFWBase(on: root)
        addCFWShadow(on: root)
        polishSoftAluminumPlateMossCrestMaterials(on: root)
    }

    private static func addCFWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAluminumPlateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFWStems(on root: SCNNode) {
        if root.childNode(withName: "htCFWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAluminumPlateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAluminumPlateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFWBees(on root: SCNNode) {
        if root.childNode(withName: "htCFWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAluminumPlateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFWDew(on root: SCNNode) {
        if root.childNode(withName: "htCFWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAluminumPlateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAluminumPlateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAluminumPlateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFWStone(on root: SCNNode) {
        if root.childNode(withName: "htCFWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAluminumPlateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumPlateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumPlateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFWBase(on root: SCNNode) {
        if root.childNode(withName: "htCFWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumPlateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumPlateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAluminumPlateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
