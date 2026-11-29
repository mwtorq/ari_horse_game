import SceneKit
import UIKit

/// Soft HT SoftPoppyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoppyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmlBlooms(on: root)
        addFmlStems(on: root)
        addFmlLeaves(on: root)
        addFmlBees(on: root)
        addFmlDew(on: root)
        addFmlGrass(on: root)
        addFmlButterfly(on: root)
        addFmlStone(on: root)
        addFmlSoil(on: root)
        addFmlCloth(on: root)
        addFmlBase(on: root)
        addFmlShadow(on: root)
        polishSoftPoppyMossCrestMaterials(on: root)
    }

    private static func addFmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoppyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmlStems(on root: SCNNode) {
        if root.childNode(withName: "htFmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoppyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoppyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmlBees(on root: SCNNode) {
        if root.childNode(withName: "htFmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoppyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmlDew(on root: SCNNode) {
        if root.childNode(withName: "htFmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoppyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoppyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoppyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmlStone(on root: SCNNode) {
        if root.childNode(withName: "htFmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoppyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPoppyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPoppyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmlBase(on root: SCNNode) {
        if root.childNode(withName: "htFmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPoppyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmlShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPoppyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoppyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
