import SceneKit
import UIKit

/// Soft HT SoftBrickPathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrickPathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQBBlooms(on: root)
        addAQBStems(on: root)
        addAQBLeaves(on: root)
        addAQBBees(on: root)
        addAQBDew(on: root)
        addAQBGrass(on: root)
        addAQBButterfly(on: root)
        addAQBStone(on: root)
        addAQBSoil(on: root)
        addAQBCloth(on: root)
        addAQBBase(on: root)
        addAQBShadow(on: root)
        polishSoftBrickPathMossCrestMaterials(on: root)
    }

    private static func addAQBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrickPathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQBStems(on root: SCNNode) {
        if root.childNode(withName: "htAQBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrickPathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrickPathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQBBees(on root: SCNNode) {
        if root.childNode(withName: "htAQBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrickPathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQBDew(on root: SCNNode) {
        if root.childNode(withName: "htAQBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrickPathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrickPathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrickPathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQBStone(on root: SCNNode) {
        if root.childNode(withName: "htAQBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrickPathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickPathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickPathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQBBase(on root: SCNNode) {
        if root.childNode(withName: "htAQBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickPathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBrickPathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrickPathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
