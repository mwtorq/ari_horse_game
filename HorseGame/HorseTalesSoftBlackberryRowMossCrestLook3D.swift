import SceneKit
import UIKit

/// Soft HT SoftBlackberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKOBlooms(on: root)
        addAKOStems(on: root)
        addAKOLeaves(on: root)
        addAKOBees(on: root)
        addAKODew(on: root)
        addAKOGrass(on: root)
        addAKOButterfly(on: root)
        addAKOStone(on: root)
        addAKOSoil(on: root)
        addAKOCloth(on: root)
        addAKOBase(on: root)
        addAKOShadow(on: root)
        polishSoftBlackberryRowMossCrestMaterials(on: root)
    }

    private static func addAKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKOStems(on root: SCNNode) {
        if root.childNode(withName: "htAKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKOBees(on root: SCNNode) {
        if root.childNode(withName: "htAKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKODew(on root: SCNNode) {
        if root.childNode(withName: "htAKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKOStone(on root: SCNNode) {
        if root.childNode(withName: "htAKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKOBase(on root: SCNNode) {
        if root.childNode(withName: "htAKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlackberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
