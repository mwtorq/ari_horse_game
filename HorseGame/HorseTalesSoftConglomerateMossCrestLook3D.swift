import SceneKit
import UIKit

/// Soft HT SoftConglomerateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConglomerateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNguBlooms(on: root)
        addNguStems(on: root)
        addNguLeaves(on: root)
        addNguBees(on: root)
        addNguDew(on: root)
        addNguGrass(on: root)
        addNguButterfly(on: root)
        addNguStone(on: root)
        addNguSoil(on: root)
        addNguCloth(on: root)
        addNguBase(on: root)
        addNguShadow(on: root)
        polishSoftConglomerateMossCrestMaterials(on: root)
    }

    private static func addNguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softConglomerateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNguStems(on root: SCNNode) {
        if root.childNode(withName: "htNguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softConglomerateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softConglomerateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNguBees(on root: SCNNode) {
        if root.childNode(withName: "htNguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softConglomerateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNguDew(on root: SCNNode) {
        if root.childNode(withName: "htNguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softConglomerateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNguGrass(on root: SCNNode) {
        if root.childNode(withName: "htNguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softConglomerateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softConglomerateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNguStone(on root: SCNNode) {
        if root.childNode(withName: "htNguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softConglomerateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNguSoil(on root: SCNNode) {
        if root.childNode(withName: "htNguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConglomerateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNguCloth(on root: SCNNode) {
        if root.childNode(withName: "htNguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConglomerateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNguBase(on root: SCNNode) {
        if root.childNode(withName: "htNguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConglomerateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNguShadow(on root: SCNNode) {
        if root.childNode(withName: "htNguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNguShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softConglomerateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConglomerateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
