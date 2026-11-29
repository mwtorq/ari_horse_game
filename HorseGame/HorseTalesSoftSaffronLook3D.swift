import SceneKit
import UIKit

/// Soft HT SoftSaffron accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaffronLook3D {

    static func applyAll(on root: SCNNode) {
        addSafBlooms(on: root)
        addSafStems(on: root)
        addSafLeaves(on: root)
        addSafBees(on: root)
        addSafDew(on: root)
        addSafGrass(on: root)
        addSafButterfly(on: root)
        addSafStone(on: root)
        addSafSoil(on: root)
        addSafCloth(on: root)
        addSafBase(on: root)
        addSafShadow(on: root)
        polishSoftSaffronMaterials(on: root)
    }

    private static func addSafBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSafBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaffronBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSafStems(on root: SCNNode) {
        if root.childNode(withName: "htSafStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaffronStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSafLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSafLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaffronLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSafBees(on root: SCNNode) {
        if root.childNode(withName: "htSafBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaffronBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSafDew(on root: SCNNode) {
        if root.childNode(withName: "htSafDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaffronDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSafGrass(on root: SCNNode) {
        if root.childNode(withName: "htSafGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaffronGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSafButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSafButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaffronButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSafStone(on root: SCNNode) {
        if root.childNode(withName: "htSafStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaffronStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSafSoil(on root: SCNNode) {
        if root.childNode(withName: "htSafSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaffronSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSafCloth(on root: SCNNode) {
        if root.childNode(withName: "htSafCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaffronCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSafBase(on root: SCNNode) {
        if root.childNode(withName: "htSafBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaffronBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSafShadow(on root: SCNNode) {
        if root.childNode(withName: "htSafShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSafShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaffronShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaffronMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
