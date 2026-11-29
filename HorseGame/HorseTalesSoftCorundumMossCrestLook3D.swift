import SceneKit
import UIKit

/// Soft HT SoftCorundumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorundumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQmwBlooms(on: root)
        addQmwStems(on: root)
        addQmwLeaves(on: root)
        addQmwBees(on: root)
        addQmwDew(on: root)
        addQmwGrass(on: root)
        addQmwButterfly(on: root)
        addQmwStone(on: root)
        addQmwSoil(on: root)
        addQmwCloth(on: root)
        addQmwBase(on: root)
        addQmwShadow(on: root)
        polishSoftCorundumMossCrestMaterials(on: root)
    }

    private static func addQmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorundumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmwStems(on root: SCNNode) {
        if root.childNode(withName: "htQmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorundumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorundumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQmwBees(on root: SCNNode) {
        if root.childNode(withName: "htQmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorundumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmwDew(on root: SCNNode) {
        if root.childNode(withName: "htQmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorundumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htQmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorundumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorundumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQmwStone(on root: SCNNode) {
        if root.childNode(withName: "htQmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorundumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htQmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorundumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htQmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorundumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmwBase(on root: SCNNode) {
        if root.childNode(withName: "htQmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorundumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htQmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQmwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCorundumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorundumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
