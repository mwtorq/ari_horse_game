import SceneKit
import UIKit

/// Soft HT SoftPastureRunInBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureRunInBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZPBlooms(on: root)
        addGZPStems(on: root)
        addGZPLeaves(on: root)
        addGZPBees(on: root)
        addGZPDew(on: root)
        addGZPGrass(on: root)
        addGZPButterfly(on: root)
        addGZPStone(on: root)
        addGZPSoil(on: root)
        addGZPCloth(on: root)
        addGZPBase(on: root)
        addGZPShadow(on: root)
        polishSoftPastureRunInBarnMossCrestMaterials(on: root)
    }

    private static func addGZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureRunInBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZPStems(on root: SCNNode) {
        if root.childNode(withName: "htGZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureRunInBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureRunInBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZPBees(on root: SCNNode) {
        if root.childNode(withName: "htGZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureRunInBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZPDew(on root: SCNNode) {
        if root.childNode(withName: "htGZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureRunInBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureRunInBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureRunInBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZPStone(on root: SCNNode) {
        if root.childNode(withName: "htGZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureRunInBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureRunInBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureRunInBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZPBase(on root: SCNNode) {
        if root.childNode(withName: "htGZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureRunInBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPastureRunInBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureRunInBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
