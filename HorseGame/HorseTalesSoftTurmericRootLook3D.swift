import SceneKit
import UIKit

/// Soft HT SoftTurmericRoot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurmericRootLook3D {

    static func applyAll(on root: SCNNode) {
        addTrrBlooms(on: root)
        addTrrStems(on: root)
        addTrrLeaves(on: root)
        addTrrBees(on: root)
        addTrrDew(on: root)
        addTrrGrass(on: root)
        addTrrButterfly(on: root)
        addTrrStone(on: root)
        addTrrSoil(on: root)
        addTrrCloth(on: root)
        addTrrBase(on: root)
        addTrrShadow(on: root)
        polishSoftTurmericRootMaterials(on: root)
    }

    private static func addTrrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurmericRootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrrStems(on root: SCNNode) {
        if root.childNode(withName: "htTrrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurmericRootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurmericRootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrrBees(on root: SCNNode) {
        if root.childNode(withName: "htTrrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurmericRootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrrDew(on root: SCNNode) {
        if root.childNode(withName: "htTrrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurmericRootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrrGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurmericRootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurmericRootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrrStone(on root: SCNNode) {
        if root.childNode(withName: "htTrrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurmericRootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrrSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrrCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrrBase(on root: SCNNode) {
        if root.childNode(withName: "htTrrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrrShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurmericRootShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurmericRootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
