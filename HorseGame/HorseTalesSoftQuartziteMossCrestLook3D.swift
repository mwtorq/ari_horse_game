import SceneKit
import UIKit

/// Soft HT SoftQuartziteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuartziteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKouBlooms(on: root)
        addKouStems(on: root)
        addKouLeaves(on: root)
        addKouBees(on: root)
        addKouDew(on: root)
        addKouGrass(on: root)
        addKouButterfly(on: root)
        addKouStone(on: root)
        addKouSoil(on: root)
        addKouCloth(on: root)
        addKouBase(on: root)
        addKouShadow(on: root)
        polishSoftQuartziteMossCrestMaterials(on: root)
    }

    private static func addKouBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKouBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuartziteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKouStems(on root: SCNNode) {
        if root.childNode(withName: "htKouStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuartziteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKouLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKouLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuartziteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKouBees(on root: SCNNode) {
        if root.childNode(withName: "htKouBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuartziteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKouDew(on root: SCNNode) {
        if root.childNode(withName: "htKouDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuartziteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKouGrass(on root: SCNNode) {
        if root.childNode(withName: "htKouGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuartziteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKouButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKouButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuartziteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKouStone(on root: SCNNode) {
        if root.childNode(withName: "htKouStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuartziteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKouSoil(on root: SCNNode) {
        if root.childNode(withName: "htKouSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuartziteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKouCloth(on root: SCNNode) {
        if root.childNode(withName: "htKouCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuartziteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKouBase(on root: SCNNode) {
        if root.childNode(withName: "htKouBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuartziteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKouShadow(on root: SCNNode) {
        if root.childNode(withName: "htKouShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKouShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softQuartziteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuartziteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
