import SceneKit
import UIKit

/// Soft HT SoftCavalloBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCavalloBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAABlooms(on: root)
        addFAAStems(on: root)
        addFAALeaves(on: root)
        addFAABees(on: root)
        addFAADew(on: root)
        addFAAGrass(on: root)
        addFAAButterfly(on: root)
        addFAAStone(on: root)
        addFAASoil(on: root)
        addFAACloth(on: root)
        addFAABase(on: root)
        addFAAShadow(on: root)
        polishSoftCavalloBootMossCrestMaterials(on: root)
    }

    private static func addFAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCavalloBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAAStems(on root: SCNNode) {
        if root.childNode(withName: "htFAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCavalloBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCavalloBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAABees(on root: SCNNode) {
        if root.childNode(withName: "htFAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCavalloBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAADew(on root: SCNNode) {
        if root.childNode(withName: "htFAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCavalloBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCavalloBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCavalloBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAAStone(on root: SCNNode) {
        if root.childNode(withName: "htFAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCavalloBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAASoil(on root: SCNNode) {
        if root.childNode(withName: "htFAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAACloth(on root: SCNNode) {
        if root.childNode(withName: "htFAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAABase(on root: SCNNode) {
        if root.childNode(withName: "htFAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCavalloBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCavalloBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
