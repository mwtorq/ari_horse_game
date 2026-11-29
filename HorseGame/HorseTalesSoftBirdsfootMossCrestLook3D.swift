import SceneKit
import UIKit

/// Soft HT SoftBirdsfootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdsfootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDkxBlooms(on: root)
        addDkxStems(on: root)
        addDkxLeaves(on: root)
        addDkxBees(on: root)
        addDkxDew(on: root)
        addDkxGrass(on: root)
        addDkxButterfly(on: root)
        addDkxStone(on: root)
        addDkxSoil(on: root)
        addDkxCloth(on: root)
        addDkxBase(on: root)
        addDkxShadow(on: root)
        polishSoftBirdsfootMossCrestMaterials(on: root)
    }

    private static func addDkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdsfootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkxStems(on root: SCNNode) {
        if root.childNode(withName: "htDkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdsfootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdsfootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDkxBees(on root: SCNNode) {
        if root.childNode(withName: "htDkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdsfootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkxDew(on root: SCNNode) {
        if root.childNode(withName: "htDkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdsfootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htDkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdsfootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdsfootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDkxStone(on root: SCNNode) {
        if root.childNode(withName: "htDkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdsfootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htDkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdsfootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htDkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdsfootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkxBase(on root: SCNNode) {
        if root.childNode(withName: "htDkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdsfootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htDkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDkxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBirdsfootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdsfootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
