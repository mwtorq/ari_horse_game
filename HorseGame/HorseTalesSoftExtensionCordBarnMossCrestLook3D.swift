import SceneKit
import UIKit

/// Soft HT SoftExtensionCordBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftExtensionCordBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVWBlooms(on: root)
        addFVWStems(on: root)
        addFVWLeaves(on: root)
        addFVWBees(on: root)
        addFVWDew(on: root)
        addFVWGrass(on: root)
        addFVWButterfly(on: root)
        addFVWStone(on: root)
        addFVWSoil(on: root)
        addFVWCloth(on: root)
        addFVWBase(on: root)
        addFVWShadow(on: root)
        polishSoftExtensionCordBarnMossCrestMaterials(on: root)
    }

    private static func addFVWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softExtensionCordBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVWStems(on root: SCNNode) {
        if root.childNode(withName: "htFVWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softExtensionCordBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softExtensionCordBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVWBees(on root: SCNNode) {
        if root.childNode(withName: "htFVWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softExtensionCordBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVWDew(on root: SCNNode) {
        if root.childNode(withName: "htFVWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softExtensionCordBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softExtensionCordBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softExtensionCordBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVWStone(on root: SCNNode) {
        if root.childNode(withName: "htFVWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softExtensionCordBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExtensionCordBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExtensionCordBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVWBase(on root: SCNNode) {
        if root.childNode(withName: "htFVWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExtensionCordBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softExtensionCordBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftExtensionCordBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
