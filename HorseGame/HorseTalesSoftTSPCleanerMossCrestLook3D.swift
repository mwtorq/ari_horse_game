import SceneKit
import UIKit

/// Soft HT SoftTSPCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTSPCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDITBlooms(on: root)
        addDITStems(on: root)
        addDITLeaves(on: root)
        addDITBees(on: root)
        addDITDew(on: root)
        addDITGrass(on: root)
        addDITButterfly(on: root)
        addDITStone(on: root)
        addDITSoil(on: root)
        addDITCloth(on: root)
        addDITBase(on: root)
        addDITShadow(on: root)
        polishSoftTSPCleanerMossCrestMaterials(on: root)
    }

    private static func addDITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTSPCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDITStems(on root: SCNNode) {
        if root.childNode(withName: "htDITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTSPCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTSPCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDITBees(on root: SCNNode) {
        if root.childNode(withName: "htDITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTSPCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDITDew(on root: SCNNode) {
        if root.childNode(withName: "htDITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTSPCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDITGrass(on root: SCNNode) {
        if root.childNode(withName: "htDITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTSPCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTSPCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDITStone(on root: SCNNode) {
        if root.childNode(withName: "htDITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTSPCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDITSoil(on root: SCNNode) {
        if root.childNode(withName: "htDITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTSPCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDITCloth(on root: SCNNode) {
        if root.childNode(withName: "htDITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTSPCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDITBase(on root: SCNNode) {
        if root.childNode(withName: "htDITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTSPCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDITShadow(on root: SCNNode) {
        if root.childNode(withName: "htDITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDITShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTSPCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTSPCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
