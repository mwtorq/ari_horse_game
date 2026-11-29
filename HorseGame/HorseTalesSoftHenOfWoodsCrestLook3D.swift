import SceneKit
import UIKit

/// Soft HT SoftHenOfWoodsCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHenOfWoodsCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHeoBlooms(on: root)
        addHeoStems(on: root)
        addHeoLeaves(on: root)
        addHeoBees(on: root)
        addHeoDew(on: root)
        addHeoGrass(on: root)
        addHeoButterfly(on: root)
        addHeoStone(on: root)
        addHeoSoil(on: root)
        addHeoCloth(on: root)
        addHeoBase(on: root)
        addHeoShadow(on: root)
        polishSoftHenOfWoodsCrestMaterials(on: root)
    }

    private static func addHeoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHeoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHenOfWoodsCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeoStems(on root: SCNNode) {
        if root.childNode(withName: "htHeoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHenOfWoodsCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHeoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHenOfWoodsCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHeoBees(on root: SCNNode) {
        if root.childNode(withName: "htHeoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHenOfWoodsCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeoDew(on root: SCNNode) {
        if root.childNode(withName: "htHeoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHenOfWoodsCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHeoGrass(on root: SCNNode) {
        if root.childNode(withName: "htHeoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHenOfWoodsCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHeoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHeoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHenOfWoodsCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHeoStone(on root: SCNNode) {
        if root.childNode(withName: "htHeoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHenOfWoodsCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHeoSoil(on root: SCNNode) {
        if root.childNode(withName: "htHeoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenOfWoodsCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeoCloth(on root: SCNNode) {
        if root.childNode(withName: "htHeoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenOfWoodsCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeoBase(on root: SCNNode) {
        if root.childNode(withName: "htHeoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenOfWoodsCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHeoShadow(on root: SCNNode) {
        if root.childNode(withName: "htHeoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHeoShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHenOfWoodsCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHenOfWoodsCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
