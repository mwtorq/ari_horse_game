import SceneKit
import UIKit

/// Soft HT SoftRefractometerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRefractometerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCPBlooms(on: root)
        addGCPStems(on: root)
        addGCPLeaves(on: root)
        addGCPBees(on: root)
        addGCPDew(on: root)
        addGCPGrass(on: root)
        addGCPButterfly(on: root)
        addGCPStone(on: root)
        addGCPSoil(on: root)
        addGCPCloth(on: root)
        addGCPBase(on: root)
        addGCPShadow(on: root)
        polishSoftRefractometerBarnMossCrestMaterials(on: root)
    }

    private static func addGCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRefractometerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCPStems(on root: SCNNode) {
        if root.childNode(withName: "htGCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRefractometerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRefractometerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCPBees(on root: SCNNode) {
        if root.childNode(withName: "htGCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRefractometerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCPDew(on root: SCNNode) {
        if root.childNode(withName: "htGCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRefractometerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRefractometerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRefractometerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCPStone(on root: SCNNode) {
        if root.childNode(withName: "htGCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRefractometerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRefractometerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRefractometerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCPBase(on root: SCNNode) {
        if root.childNode(withName: "htGCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRefractometerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRefractometerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRefractometerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
