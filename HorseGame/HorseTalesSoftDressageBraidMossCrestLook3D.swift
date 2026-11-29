import SceneKit
import UIKit

/// Soft HT SoftDressageBraidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDressageBraidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSOBlooms(on: root)
        addFSOStems(on: root)
        addFSOLeaves(on: root)
        addFSOBees(on: root)
        addFSODew(on: root)
        addFSOGrass(on: root)
        addFSOButterfly(on: root)
        addFSOStone(on: root)
        addFSOSoil(on: root)
        addFSOCloth(on: root)
        addFSOBase(on: root)
        addFSOShadow(on: root)
        polishSoftDressageBraidMossCrestMaterials(on: root)
    }

    private static func addFSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDressageBraidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSOStems(on root: SCNNode) {
        if root.childNode(withName: "htFSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDressageBraidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDressageBraidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSOBees(on root: SCNNode) {
        if root.childNode(withName: "htFSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDressageBraidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSODew(on root: SCNNode) {
        if root.childNode(withName: "htFSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDressageBraidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDressageBraidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDressageBraidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSOStone(on root: SCNNode) {
        if root.childNode(withName: "htFSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDressageBraidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDressageBraidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDressageBraidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSOBase(on root: SCNNode) {
        if root.childNode(withName: "htFSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDressageBraidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDressageBraidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDressageBraidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
