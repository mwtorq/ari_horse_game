import SceneKit
import UIKit

/// Soft HT SoftAlkaliSacatonCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlkaliSacatonCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addApqBlooms(on: root)
        addApqStems(on: root)
        addApqLeaves(on: root)
        addApqBees(on: root)
        addApqDew(on: root)
        addApqGrass(on: root)
        addApqButterfly(on: root)
        addApqStone(on: root)
        addApqSoil(on: root)
        addApqCloth(on: root)
        addApqBase(on: root)
        addApqShadow(on: root)
        polishSoftAlkaliSacatonCrestMaterials(on: root)
    }

    private static func addApqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htApqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlkaliSacatonCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApqStems(on root: SCNNode) {
        if root.childNode(withName: "htApqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlkaliSacatonCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addApqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htApqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlkaliSacatonCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addApqBees(on root: SCNNode) {
        if root.childNode(withName: "htApqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlkaliSacatonCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApqDew(on root: SCNNode) {
        if root.childNode(withName: "htApqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlkaliSacatonCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addApqGrass(on root: SCNNode) {
        if root.childNode(withName: "htApqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlkaliSacatonCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addApqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htApqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlkaliSacatonCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addApqStone(on root: SCNNode) {
        if root.childNode(withName: "htApqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlkaliSacatonCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addApqSoil(on root: SCNNode) {
        if root.childNode(withName: "htApqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliSacatonCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApqCloth(on root: SCNNode) {
        if root.childNode(withName: "htApqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliSacatonCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApqBase(on root: SCNNode) {
        if root.childNode(withName: "htApqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliSacatonCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addApqShadow(on root: SCNNode) {
        if root.childNode(withName: "htApqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htApqShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAlkaliSacatonCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlkaliSacatonCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
