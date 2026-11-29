import SceneKit
import UIKit

/// Soft HT SoftPeaPod accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeaPodLook3D {

    static func applyAll(on root: SCNNode) {
        addPpdBlooms(on: root)
        addPpdStems(on: root)
        addPpdLeaves(on: root)
        addPpdBees(on: root)
        addPpdDew(on: root)
        addPpdGrass(on: root)
        addPpdButterfly(on: root)
        addPpdStone(on: root)
        addPpdSoil(on: root)
        addPpdCloth(on: root)
        addPpdBase(on: root)
        addPpdShadow(on: root)
        polishSoftPeaPodMaterials(on: root)
    }

    private static func addPpdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeaPodBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpdStems(on root: SCNNode) {
        if root.childNode(withName: "htPpdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeaPodStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeaPodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpdBees(on root: SCNNode) {
        if root.childNode(withName: "htPpdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeaPodBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpdDew(on root: SCNNode) {
        if root.childNode(withName: "htPpdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeaPodDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpdGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeaPodGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeaPodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpdStone(on root: SCNNode) {
        if root.childNode(withName: "htPpdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeaPodStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpdSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaPodSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpdCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaPodCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpdBase(on root: SCNNode) {
        if root.childNode(withName: "htPpdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaPodBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpdShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeaPodShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeaPodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
