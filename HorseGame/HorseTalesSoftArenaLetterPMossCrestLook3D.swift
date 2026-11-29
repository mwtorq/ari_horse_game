import SceneKit
import UIKit

/// Soft HT SoftArenaLetterPMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterPMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMYBlooms(on: root)
        addFMYStems(on: root)
        addFMYLeaves(on: root)
        addFMYBees(on: root)
        addFMYDew(on: root)
        addFMYGrass(on: root)
        addFMYButterfly(on: root)
        addFMYStone(on: root)
        addFMYSoil(on: root)
        addFMYCloth(on: root)
        addFMYBase(on: root)
        addFMYShadow(on: root)
        polishSoftArenaLetterPMossCrestMaterials(on: root)
    }

    private static func addFMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterPMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMYStems(on root: SCNNode) {
        if root.childNode(withName: "htFMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterPMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterPMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMYBees(on root: SCNNode) {
        if root.childNode(withName: "htFMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterPMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMYDew(on root: SCNNode) {
        if root.childNode(withName: "htFMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterPMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterPMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterPMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMYStone(on root: SCNNode) {
        if root.childNode(withName: "htFMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterPMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaLetterPMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaLetterPMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMYBase(on root: SCNNode) {
        if root.childNode(withName: "htFMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaLetterPMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softArenaLetterPMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterPMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
