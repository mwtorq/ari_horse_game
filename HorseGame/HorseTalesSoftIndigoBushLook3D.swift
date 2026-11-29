import SceneKit
import UIKit

/// Soft HT SoftIndigoBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIndigoBushLook3D {

    static func applyAll(on root: SCNNode) {
        addInbBlooms(on: root)
        addInbStems(on: root)
        addInbLeaves(on: root)
        addInbBees(on: root)
        addInbDew(on: root)
        addInbGrass(on: root)
        addInbButterfly(on: root)
        addInbStone(on: root)
        addInbSoil(on: root)
        addInbCloth(on: root)
        addInbBase(on: root)
        addInbShadow(on: root)
        polishSoftIndigoBushMaterials(on: root)
    }

    private static func addInbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htInbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIndigoBushBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInbStems(on root: SCNNode) {
        if root.childNode(withName: "htInbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIndigoBushStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htInbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIndigoBushLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addInbBees(on root: SCNNode) {
        if root.childNode(withName: "htInbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIndigoBushBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInbDew(on root: SCNNode) {
        if root.childNode(withName: "htInbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIndigoBushDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addInbGrass(on root: SCNNode) {
        if root.childNode(withName: "htInbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIndigoBushGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addInbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htInbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIndigoBushButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addInbStone(on root: SCNNode) {
        if root.childNode(withName: "htInbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIndigoBushStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addInbSoil(on root: SCNNode) {
        if root.childNode(withName: "htInbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInbCloth(on root: SCNNode) {
        if root.childNode(withName: "htInbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInbBase(on root: SCNNode) {
        if root.childNode(withName: "htInbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addInbShadow(on root: SCNNode) {
        if root.childNode(withName: "htInbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htInbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIndigoBushShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIndigoBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
