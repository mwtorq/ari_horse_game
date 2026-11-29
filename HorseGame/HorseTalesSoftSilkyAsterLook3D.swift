import SceneKit
import UIKit

/// Soft HT SoftSilkyAster accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSilkyAsterLook3D {

    static func applyAll(on root: SCNNode) {
        addSikBlooms(on: root)
        addSikStems(on: root)
        addSikLeaves(on: root)
        addSikBees(on: root)
        addSikDew(on: root)
        addSikGrass(on: root)
        addSikButterfly(on: root)
        addSikStone(on: root)
        addSikSoil(on: root)
        addSikCloth(on: root)
        addSikBase(on: root)
        addSikShadow(on: root)
        polishSoftSilkyAsterMaterials(on: root)
    }

    private static func addSikBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSikBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSilkyAsterBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSikStems(on root: SCNNode) {
        if root.childNode(withName: "htSikStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSilkyAsterStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSikLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSikLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSilkyAsterLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSikBees(on root: SCNNode) {
        if root.childNode(withName: "htSikBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSilkyAsterBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSikDew(on root: SCNNode) {
        if root.childNode(withName: "htSikDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSilkyAsterDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSikGrass(on root: SCNNode) {
        if root.childNode(withName: "htSikGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSilkyAsterGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSikButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSikButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSilkyAsterButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSikStone(on root: SCNNode) {
        if root.childNode(withName: "htSikStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSilkyAsterStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSikSoil(on root: SCNNode) {
        if root.childNode(withName: "htSikSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilkyAsterSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSikCloth(on root: SCNNode) {
        if root.childNode(withName: "htSikCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilkyAsterCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSikBase(on root: SCNNode) {
        if root.childNode(withName: "htSikBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilkyAsterBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSikShadow(on root: SCNNode) {
        if root.childNode(withName: "htSikShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSikShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSilkyAsterShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSilkyAsterMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
