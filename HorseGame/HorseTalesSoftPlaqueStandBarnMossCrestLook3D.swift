import SceneKit
import UIKit

/// Soft HT SoftPlaqueStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYPBlooms(on: root)
        addIYPStems(on: root)
        addIYPLeaves(on: root)
        addIYPBees(on: root)
        addIYPDew(on: root)
        addIYPGrass(on: root)
        addIYPButterfly(on: root)
        addIYPStone(on: root)
        addIYPSoil(on: root)
        addIYPCloth(on: root)
        addIYPBase(on: root)
        addIYPShadow(on: root)
        polishSoftPlaqueStandBarnMossCrestMaterials(on: root)
    }

    private static func addIYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYPStems(on root: SCNNode) {
        if root.childNode(withName: "htIYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYPBees(on root: SCNNode) {
        if root.childNode(withName: "htIYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYPDew(on root: SCNNode) {
        if root.childNode(withName: "htIYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYPStone(on root: SCNNode) {
        if root.childNode(withName: "htIYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYPBase(on root: SCNNode) {
        if root.childNode(withName: "htIYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlaqueStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
