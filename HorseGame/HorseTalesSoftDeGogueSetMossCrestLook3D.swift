import SceneKit
import UIKit

/// Soft HT SoftDeGogueSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeGogueSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVPBlooms(on: root)
        addBVPStems(on: root)
        addBVPLeaves(on: root)
        addBVPBees(on: root)
        addBVPDew(on: root)
        addBVPGrass(on: root)
        addBVPButterfly(on: root)
        addBVPStone(on: root)
        addBVPSoil(on: root)
        addBVPCloth(on: root)
        addBVPBase(on: root)
        addBVPShadow(on: root)
        polishSoftDeGogueSetMossCrestMaterials(on: root)
    }

    private static func addBVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeGogueSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVPStems(on root: SCNNode) {
        if root.childNode(withName: "htBVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeGogueSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeGogueSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVPBees(on root: SCNNode) {
        if root.childNode(withName: "htBVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeGogueSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVPDew(on root: SCNNode) {
        if root.childNode(withName: "htBVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeGogueSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeGogueSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeGogueSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVPStone(on root: SCNNode) {
        if root.childNode(withName: "htBVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeGogueSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeGogueSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeGogueSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVPBase(on root: SCNNode) {
        if root.childNode(withName: "htBVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeGogueSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVPShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeGogueSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeGogueSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
