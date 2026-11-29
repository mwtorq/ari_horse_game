import SceneKit
import UIKit

/// Soft HT SoftCowslipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowslipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDteBlooms(on: root)
        addDteStems(on: root)
        addDteLeaves(on: root)
        addDteBees(on: root)
        addDteDew(on: root)
        addDteGrass(on: root)
        addDteButterfly(on: root)
        addDteStone(on: root)
        addDteSoil(on: root)
        addDteCloth(on: root)
        addDteBase(on: root)
        addDteShadow(on: root)
        polishSoftCowslipMossCrestMaterials(on: root)
    }

    private static func addDteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowslipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDteStems(on root: SCNNode) {
        if root.childNode(withName: "htDteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowslipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowslipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDteBees(on root: SCNNode) {
        if root.childNode(withName: "htDteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowslipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDteDew(on root: SCNNode) {
        if root.childNode(withName: "htDteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowslipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDteGrass(on root: SCNNode) {
        if root.childNode(withName: "htDteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowslipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowslipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDteStone(on root: SCNNode) {
        if root.childNode(withName: "htDteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowslipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDteSoil(on root: SCNNode) {
        if root.childNode(withName: "htDteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCowslipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDteCloth(on root: SCNNode) {
        if root.childNode(withName: "htDteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCowslipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDteBase(on root: SCNNode) {
        if root.childNode(withName: "htDteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCowslipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDteShadow(on root: SCNNode) {
        if root.childNode(withName: "htDteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDteShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCowslipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowslipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
