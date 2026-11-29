import SceneKit
import UIKit

/// Soft HT SoftLoganberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLoganberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKWBlooms(on: root)
        addAKWStems(on: root)
        addAKWLeaves(on: root)
        addAKWBees(on: root)
        addAKWDew(on: root)
        addAKWGrass(on: root)
        addAKWButterfly(on: root)
        addAKWStone(on: root)
        addAKWSoil(on: root)
        addAKWCloth(on: root)
        addAKWBase(on: root)
        addAKWShadow(on: root)
        polishSoftLoganberryRowMossCrestMaterials(on: root)
    }

    private static func addAKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLoganberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKWStems(on root: SCNNode) {
        if root.childNode(withName: "htAKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLoganberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLoganberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKWBees(on root: SCNNode) {
        if root.childNode(withName: "htAKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLoganberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKWDew(on root: SCNNode) {
        if root.childNode(withName: "htAKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLoganberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLoganberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLoganberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKWStone(on root: SCNNode) {
        if root.childNode(withName: "htAKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLoganberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoganberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoganberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKWBase(on root: SCNNode) {
        if root.childNode(withName: "htAKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoganberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKWShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLoganberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLoganberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
