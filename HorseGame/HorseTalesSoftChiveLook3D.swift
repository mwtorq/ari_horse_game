import SceneKit
import UIKit

/// Soft HT SoftChive accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiveLook3D {

    static func applyAll(on root: SCNNode) {
        addChvBlooms(on: root)
        addChvStems(on: root)
        addChvLeaves(on: root)
        addChvBees(on: root)
        addChvDew(on: root)
        addChvGrass(on: root)
        addChvButterfly(on: root)
        addChvStone(on: root)
        addChvSoil(on: root)
        addChvCloth(on: root)
        addChvBase(on: root)
        addChvShadow(on: root)
        polishSoftChiveMaterials(on: root)
    }

    private static func addChvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htChvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiveBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChvStems(on root: SCNNode) {
        if root.childNode(withName: "htChvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiveStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htChvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiveLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addChvBees(on root: SCNNode) {
        if root.childNode(withName: "htChvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiveBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChvDew(on root: SCNNode) {
        if root.childNode(withName: "htChvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiveDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addChvGrass(on root: SCNNode) {
        if root.childNode(withName: "htChvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiveGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addChvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htChvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiveButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addChvStone(on root: SCNNode) {
        if root.childNode(withName: "htChvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiveStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addChvSoil(on root: SCNNode) {
        if root.childNode(withName: "htChvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChvCloth(on root: SCNNode) {
        if root.childNode(withName: "htChvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChvBase(on root: SCNNode) {
        if root.childNode(withName: "htChvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addChvShadow(on root: SCNNode) {
        if root.childNode(withName: "htChvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htChvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiveShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
