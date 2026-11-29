import SceneKit
import UIKit

/// Soft HT SoftThrustMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrustMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEyfBlooms(on: root)
        addEyfStems(on: root)
        addEyfLeaves(on: root)
        addEyfBees(on: root)
        addEyfDew(on: root)
        addEyfGrass(on: root)
        addEyfButterfly(on: root)
        addEyfStone(on: root)
        addEyfSoil(on: root)
        addEyfCloth(on: root)
        addEyfBase(on: root)
        addEyfShadow(on: root)
        polishSoftThrustMossCrestMaterials(on: root)
    }

    private static func addEyfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEyfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrustMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyfStems(on root: SCNNode) {
        if root.childNode(withName: "htEyfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrustMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEyfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrustMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEyfBees(on root: SCNNode) {
        if root.childNode(withName: "htEyfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrustMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyfDew(on root: SCNNode) {
        if root.childNode(withName: "htEyfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrustMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEyfGrass(on root: SCNNode) {
        if root.childNode(withName: "htEyfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrustMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEyfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEyfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrustMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEyfStone(on root: SCNNode) {
        if root.childNode(withName: "htEyfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrustMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEyfSoil(on root: SCNNode) {
        if root.childNode(withName: "htEyfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrustMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyfCloth(on root: SCNNode) {
        if root.childNode(withName: "htEyfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrustMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyfBase(on root: SCNNode) {
        if root.childNode(withName: "htEyfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrustMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEyfShadow(on root: SCNNode) {
        if root.childNode(withName: "htEyfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEyfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThrustMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrustMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
