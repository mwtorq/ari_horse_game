import SceneKit
import UIKit

/// Soft HT SoftEnglishModenaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnglishModenaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBQSBlooms(on: root)
        addBQSStems(on: root)
        addBQSLeaves(on: root)
        addBQSBees(on: root)
        addBQSDew(on: root)
        addBQSGrass(on: root)
        addBQSButterfly(on: root)
        addBQSStone(on: root)
        addBQSSoil(on: root)
        addBQSCloth(on: root)
        addBQSBase(on: root)
        addBQSShadow(on: root)
        polishSoftEnglishModenaMossCrestMaterials(on: root)
    }

    private static func addBQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnglishModenaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQSStems(on root: SCNNode) {
        if root.childNode(withName: "htBQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnglishModenaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnglishModenaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBQSBees(on root: SCNNode) {
        if root.childNode(withName: "htBQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnglishModenaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQSDew(on root: SCNNode) {
        if root.childNode(withName: "htBQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnglishModenaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnglishModenaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnglishModenaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBQSStone(on root: SCNNode) {
        if root.childNode(withName: "htBQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnglishModenaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnglishModenaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnglishModenaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQSBase(on root: SCNNode) {
        if root.childNode(withName: "htBQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnglishModenaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBQSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnglishModenaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnglishModenaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
