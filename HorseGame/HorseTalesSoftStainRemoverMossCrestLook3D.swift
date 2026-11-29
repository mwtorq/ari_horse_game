import SceneKit
import UIKit

/// Soft HT SoftStainRemoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStainRemoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFTBlooms(on: root)
        addBFTStems(on: root)
        addBFTLeaves(on: root)
        addBFTBees(on: root)
        addBFTDew(on: root)
        addBFTGrass(on: root)
        addBFTButterfly(on: root)
        addBFTStone(on: root)
        addBFTSoil(on: root)
        addBFTCloth(on: root)
        addBFTBase(on: root)
        addBFTShadow(on: root)
        polishSoftStainRemoverMossCrestMaterials(on: root)
    }

    private static func addBFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStainRemoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFTStems(on root: SCNNode) {
        if root.childNode(withName: "htBFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStainRemoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStainRemoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFTBees(on root: SCNNode) {
        if root.childNode(withName: "htBFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStainRemoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFTDew(on root: SCNNode) {
        if root.childNode(withName: "htBFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStainRemoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStainRemoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStainRemoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFTStone(on root: SCNNode) {
        if root.childNode(withName: "htBFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStainRemoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStainRemoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStainRemoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFTBase(on root: SCNNode) {
        if root.childNode(withName: "htBFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStainRemoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStainRemoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStainRemoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
