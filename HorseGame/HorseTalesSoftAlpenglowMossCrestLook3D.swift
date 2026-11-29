import SceneKit
import UIKit

/// Soft HT SoftAlpenglowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlpenglowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFoyBlooms(on: root)
        addFoyStems(on: root)
        addFoyLeaves(on: root)
        addFoyBees(on: root)
        addFoyDew(on: root)
        addFoyGrass(on: root)
        addFoyButterfly(on: root)
        addFoyStone(on: root)
        addFoySoil(on: root)
        addFoyCloth(on: root)
        addFoyBase(on: root)
        addFoyShadow(on: root)
        polishSoftAlpenglowMossCrestMaterials(on: root)
    }

    private static func addFoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlpenglowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoyStems(on root: SCNNode) {
        if root.childNode(withName: "htFoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlpenglowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlpenglowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFoyBees(on root: SCNNode) {
        if root.childNode(withName: "htFoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlpenglowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoyDew(on root: SCNNode) {
        if root.childNode(withName: "htFoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlpenglowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htFoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlpenglowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlpenglowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoyStone(on root: SCNNode) {
        if root.childNode(withName: "htFoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlpenglowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFoySoil(on root: SCNNode) {
        if root.childNode(withName: "htFoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoySoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlpenglowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htFoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlpenglowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFoyBase(on root: SCNNode) {
        if root.childNode(withName: "htFoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlpenglowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htFoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoyShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlpenglowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlpenglowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
