import SceneKit
import UIKit

/// Soft HT SoftCavalettiBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavalettiBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMABlooms(on: root)
        addFMAStems(on: root)
        addFMALeaves(on: root)
        addFMABees(on: root)
        addFMADew(on: root)
        addFMAGrass(on: root)
        addFMAButterfly(on: root)
        addFMAStone(on: root)
        addFMASoil(on: root)
        addFMACloth(on: root)
        addFMABase(on: root)
        addFMAShadow(on: root)
        polishSoftCavalettiBarnMossCrestMaterials(on: root)
    }

    private static func addFMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavalettiBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMAStems(on root: SCNNode) {
        if root.childNode(withName: "htFMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavalettiBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavalettiBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMABees(on root: SCNNode) {
        if root.childNode(withName: "htFMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavalettiBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMADew(on root: SCNNode) {
        if root.childNode(withName: "htFMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavalettiBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavalettiBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavalettiBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMAStone(on root: SCNNode) {
        if root.childNode(withName: "htFMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavalettiBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMASoil(on root: SCNNode) {
        if root.childNode(withName: "htFMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCavalettiBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMACloth(on root: SCNNode) {
        if root.childNode(withName: "htFMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCavalettiBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMABase(on root: SCNNode) {
        if root.childNode(withName: "htFMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCavalettiBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCavalettiBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavalettiBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
