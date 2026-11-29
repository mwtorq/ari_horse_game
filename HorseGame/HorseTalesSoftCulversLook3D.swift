import SceneKit
import UIKit

/// Soft HT SoftCulvers accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCulversLook3D {

    static func applyAll(on root: SCNNode) {
        addCuvBlooms(on: root)
        addCuvStems(on: root)
        addCuvLeaves(on: root)
        addCuvBees(on: root)
        addCuvDew(on: root)
        addCuvGrass(on: root)
        addCuvButterfly(on: root)
        addCuvStone(on: root)
        addCuvSoil(on: root)
        addCuvCloth(on: root)
        addCuvBase(on: root)
        addCuvShadow(on: root)
        polishSoftCulversMaterials(on: root)
    }

    private static func addCuvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCuvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCulversBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuvStems(on root: SCNNode) {
        if root.childNode(withName: "htCuvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCulversStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCuvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCulversLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.50)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCuvBees(on root: SCNNode) {
        if root.childNode(withName: "htCuvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCulversBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuvDew(on root: SCNNode) {
        if root.childNode(withName: "htCuvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCulversDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.60)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCuvGrass(on root: SCNNode) {
        if root.childNode(withName: "htCuvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCulversGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCuvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCuvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCulversButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCuvStone(on root: SCNNode) {
        if root.childNode(withName: "htCuvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCulversStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.70)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCuvSoil(on root: SCNNode) {
        if root.childNode(withName: "htCuvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.60)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuvCloth(on root: SCNNode) {
        if root.childNode(withName: "htCuvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.60)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuvBase(on root: SCNNode) {
        if root.childNode(withName: "htCuvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.60)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCuvShadow(on root: SCNNode) {
        if root.childNode(withName: "htCuvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCuvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.60)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCulversMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
