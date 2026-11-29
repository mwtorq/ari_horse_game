import SceneKit
import UIKit

/// Soft HT SoftArrowroot accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArrowrootLook3D {

    static func applyAll(on root: SCNNode) {
        addArrBlooms(on: root)
        addArrStems(on: root)
        addArrLeaves(on: root)
        addArrBees(on: root)
        addArrDew(on: root)
        addArrGrass(on: root)
        addArrButterfly(on: root)
        addArrStone(on: root)
        addArrSoil(on: root)
        addArrCloth(on: root)
        addArrBase(on: root)
        addArrShadow(on: root)
        polishSoftArrowrootMaterials(on: root)
    }

    private static func addArrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htArrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArrowrootBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArrStems(on root: SCNNode) {
        if root.childNode(withName: "htArrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArrowrootStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htArrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArrowrootLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addArrBees(on root: SCNNode) {
        if root.childNode(withName: "htArrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArrowrootBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArrDew(on root: SCNNode) {
        if root.childNode(withName: "htArrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArrowrootDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addArrGrass(on root: SCNNode) {
        if root.childNode(withName: "htArrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArrowrootGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addArrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htArrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArrowrootButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addArrStone(on root: SCNNode) {
        if root.childNode(withName: "htArrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArrowrootStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addArrSoil(on root: SCNNode) {
        if root.childNode(withName: "htArrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowrootSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArrCloth(on root: SCNNode) {
        if root.childNode(withName: "htArrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowrootCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArrBase(on root: SCNNode) {
        if root.childNode(withName: "htArrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowrootBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addArrShadow(on root: SCNNode) {
        if root.childNode(withName: "htArrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htArrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArrowrootShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArrowrootMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
