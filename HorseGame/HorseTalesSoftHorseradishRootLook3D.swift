import SceneKit
import UIKit

/// Soft HT SoftHorseradishRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseradishRootLook3D {

    static func applyAll(on root: SCNNode) {
        addHrrBlooms(on: root)
        addHrrStems(on: root)
        addHrrLeaves(on: root)
        addHrrBees(on: root)
        addHrrDew(on: root)
        addHrrGrass(on: root)
        addHrrButterfly(on: root)
        addHrrStone(on: root)
        addHrrSoil(on: root)
        addHrrCloth(on: root)
        addHrrBase(on: root)
        addHrrShadow(on: root)
        polishSoftHorseradishRootMaterials(on: root)
    }

    private static func addHrrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHrrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseradishRootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrrStems(on root: SCNNode) {
        if root.childNode(withName: "htHrrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseradishRootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHrrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseradishRootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHrrBees(on root: SCNNode) {
        if root.childNode(withName: "htHrrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseradishRootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrrDew(on root: SCNNode) {
        if root.childNode(withName: "htHrrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseradishRootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHrrGrass(on root: SCNNode) {
        if root.childNode(withName: "htHrrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseradishRootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHrrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHrrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseradishRootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHrrStone(on root: SCNNode) {
        if root.childNode(withName: "htHrrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseradishRootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHrrSoil(on root: SCNNode) {
        if root.childNode(withName: "htHrrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishRootSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrrCloth(on root: SCNNode) {
        if root.childNode(withName: "htHrrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishRootCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrrBase(on root: SCNNode) {
        if root.childNode(withName: "htHrrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishRootBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHrrShadow(on root: SCNNode) {
        if root.childNode(withName: "htHrrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHrrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorseradishRootShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseradishRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
