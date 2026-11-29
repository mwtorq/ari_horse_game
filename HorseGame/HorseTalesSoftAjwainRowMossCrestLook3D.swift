import SceneKit
import UIKit

/// Soft HT SoftAjwainRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjwainRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGBBlooms(on: root)
        addAGBStems(on: root)
        addAGBLeaves(on: root)
        addAGBBees(on: root)
        addAGBDew(on: root)
        addAGBGrass(on: root)
        addAGBButterfly(on: root)
        addAGBStone(on: root)
        addAGBSoil(on: root)
        addAGBCloth(on: root)
        addAGBBase(on: root)
        addAGBShadow(on: root)
        polishSoftAjwainRowMossCrestMaterials(on: root)
    }

    private static func addAGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjwainRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGBStems(on root: SCNNode) {
        if root.childNode(withName: "htAGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjwainRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjwainRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGBBees(on root: SCNNode) {
        if root.childNode(withName: "htAGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjwainRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGBDew(on root: SCNNode) {
        if root.childNode(withName: "htAGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjwainRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjwainRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjwainRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGBStone(on root: SCNNode) {
        if root.childNode(withName: "htAGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjwainRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGBBase(on root: SCNNode) {
        if root.childNode(withName: "htAGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAjwainRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjwainRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
