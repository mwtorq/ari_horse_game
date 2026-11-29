import SceneKit
import UIKit

/// Soft HT SoftClove accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCloveLook3D {

    static func applyAll(on root: SCNNode) {
        addClvBlooms(on: root)
        addClvStems(on: root)
        addClvLeaves(on: root)
        addClvBees(on: root)
        addClvDew(on: root)
        addClvGrass(on: root)
        addClvButterfly(on: root)
        addClvStone(on: root)
        addClvSoil(on: root)
        addClvCloth(on: root)
        addClvBase(on: root)
        addClvShadow(on: root)
        polishSoftCloveMaterials(on: root)
    }

    private static func addClvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCloveBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClvStems(on root: SCNNode) {
        if root.childNode(withName: "htClvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCloveStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCloveLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClvBees(on root: SCNNode) {
        if root.childNode(withName: "htClvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCloveBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClvDew(on root: SCNNode) {
        if root.childNode(withName: "htClvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCloveDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClvGrass(on root: SCNNode) {
        if root.childNode(withName: "htClvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCloveGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCloveButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClvStone(on root: SCNNode) {
        if root.childNode(withName: "htClvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCloveStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClvSoil(on root: SCNNode) {
        if root.childNode(withName: "htClvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCloveSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClvCloth(on root: SCNNode) {
        if root.childNode(withName: "htClvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCloveCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClvBase(on root: SCNNode) {
        if root.childNode(withName: "htClvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCloveBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClvShadow(on root: SCNNode) {
        if root.childNode(withName: "htClvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCloveShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCloveMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
