import SceneKit
import UIKit

/// Soft HT SoftTableRunnerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTableRunnerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVABlooms(on: root)
        addDVAStems(on: root)
        addDVALeaves(on: root)
        addDVABees(on: root)
        addDVADew(on: root)
        addDVAGrass(on: root)
        addDVAButterfly(on: root)
        addDVAStone(on: root)
        addDVASoil(on: root)
        addDVACloth(on: root)
        addDVABase(on: root)
        addDVAShadow(on: root)
        polishSoftTableRunnerMossCrestMaterials(on: root)
    }

    private static func addDVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTableRunnerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVAStems(on root: SCNNode) {
        if root.childNode(withName: "htDVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTableRunnerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTableRunnerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVABees(on root: SCNNode) {
        if root.childNode(withName: "htDVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTableRunnerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVADew(on root: SCNNode) {
        if root.childNode(withName: "htDVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTableRunnerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTableRunnerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTableRunnerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVAStone(on root: SCNNode) {
        if root.childNode(withName: "htDVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTableRunnerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVASoil(on root: SCNNode) {
        if root.childNode(withName: "htDVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTableRunnerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVACloth(on root: SCNNode) {
        if root.childNode(withName: "htDVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTableRunnerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVABase(on root: SCNNode) {
        if root.childNode(withName: "htDVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTableRunnerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTableRunnerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTableRunnerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
