import SceneKit
import UIKit

/// Soft HT SoftLetterConeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLetterConeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMPBlooms(on: root)
        addFMPStems(on: root)
        addFMPLeaves(on: root)
        addFMPBees(on: root)
        addFMPDew(on: root)
        addFMPGrass(on: root)
        addFMPButterfly(on: root)
        addFMPStone(on: root)
        addFMPSoil(on: root)
        addFMPCloth(on: root)
        addFMPBase(on: root)
        addFMPShadow(on: root)
        polishSoftLetterConeBarnMossCrestMaterials(on: root)
    }

    private static func addFMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softLetterConeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMPStems(on root: SCNNode) {
        if root.childNode(withName: "htFMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softLetterConeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softLetterConeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMPBees(on root: SCNNode) {
        if root.childNode(withName: "htFMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softLetterConeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMPDew(on root: SCNNode) {
        if root.childNode(withName: "htFMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softLetterConeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softLetterConeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softLetterConeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMPStone(on root: SCNNode) {
        if root.childNode(withName: "htFMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softLetterConeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLetterConeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLetterConeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMPBase(on root: SCNNode) {
        if root.childNode(withName: "htFMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLetterConeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softLetterConeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLetterConeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
