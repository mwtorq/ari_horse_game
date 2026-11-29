import SceneKit
import UIKit

/// Soft HT SoftComfreyLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComfreyLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCfyBlooms(on: root)
        addCfyStems(on: root)
        addCfyLeaves(on: root)
        addCfyBees(on: root)
        addCfyDew(on: root)
        addCfyGrass(on: root)
        addCfyButterfly(on: root)
        addCfyStone(on: root)
        addCfySoil(on: root)
        addCfyCloth(on: root)
        addCfyBase(on: root)
        addCfyShadow(on: root)
        polishSoftComfreyLeafMaterials(on: root)
    }

    private static func addCfyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCfyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softComfreyLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfyStems(on root: SCNNode) {
        if root.childNode(withName: "htCfyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softComfreyLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCfyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softComfreyLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCfyBees(on root: SCNNode) {
        if root.childNode(withName: "htCfyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softComfreyLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfyDew(on root: SCNNode) {
        if root.childNode(withName: "htCfyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softComfreyLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCfyGrass(on root: SCNNode) {
        if root.childNode(withName: "htCfyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softComfreyLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCfyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCfyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softComfreyLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCfyStone(on root: SCNNode) {
        if root.childNode(withName: "htCfyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softComfreyLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCfySoil(on root: SCNNode) {
        if root.childNode(withName: "htCfySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfyCloth(on root: SCNNode) {
        if root.childNode(withName: "htCfyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfyBase(on root: SCNNode) {
        if root.childNode(withName: "htCfyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCfyShadow(on root: SCNNode) {
        if root.childNode(withName: "htCfyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCfyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComfreyLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
