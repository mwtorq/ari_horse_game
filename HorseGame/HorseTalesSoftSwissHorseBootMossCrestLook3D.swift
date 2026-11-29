import SceneKit
import UIKit

/// Soft HT SoftSwissHorseBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSwissHorseBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAEBlooms(on: root)
        addFAEStems(on: root)
        addFAELeaves(on: root)
        addFAEBees(on: root)
        addFAEDew(on: root)
        addFAEGrass(on: root)
        addFAEButterfly(on: root)
        addFAEStone(on: root)
        addFAESoil(on: root)
        addFAECloth(on: root)
        addFAEBase(on: root)
        addFAEShadow(on: root)
        polishSoftSwissHorseBootMossCrestMaterials(on: root)
    }

    private static func addFAEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSwissHorseBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAEStems(on root: SCNNode) {
        if root.childNode(withName: "htFAEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSwissHorseBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSwissHorseBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAEBees(on root: SCNNode) {
        if root.childNode(withName: "htFAEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSwissHorseBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAEDew(on root: SCNNode) {
        if root.childNode(withName: "htFAEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSwissHorseBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSwissHorseBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSwissHorseBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAEStone(on root: SCNNode) {
        if root.childNode(withName: "htFAEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSwissHorseBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAESoil(on root: SCNNode) {
        if root.childNode(withName: "htFAESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwissHorseBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAECloth(on root: SCNNode) {
        if root.childNode(withName: "htFAECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwissHorseBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAEBase(on root: SCNNode) {
        if root.childNode(withName: "htFAEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwissHorseBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSwissHorseBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSwissHorseBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
