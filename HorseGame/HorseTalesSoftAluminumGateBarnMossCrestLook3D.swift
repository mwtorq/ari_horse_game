import SceneKit
import UIKit

/// Soft HT SoftAluminumGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAluminumGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWWBlooms(on: root)
        addFWWStems(on: root)
        addFWWLeaves(on: root)
        addFWWBees(on: root)
        addFWWDew(on: root)
        addFWWGrass(on: root)
        addFWWButterfly(on: root)
        addFWWStone(on: root)
        addFWWSoil(on: root)
        addFWWCloth(on: root)
        addFWWBase(on: root)
        addFWWShadow(on: root)
        polishSoftAluminumGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAluminumGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWWStems(on root: SCNNode) {
        if root.childNode(withName: "htFWWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAluminumGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAluminumGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWWBees(on root: SCNNode) {
        if root.childNode(withName: "htFWWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAluminumGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWWDew(on root: SCNNode) {
        if root.childNode(withName: "htFWWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAluminumGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAluminumGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAluminumGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWWStone(on root: SCNNode) {
        if root.childNode(withName: "htFWWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAluminumGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWWBase(on root: SCNNode) {
        if root.childNode(withName: "htFWWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAluminumGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAluminumGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
