import SceneKit
import UIKit

/// Soft HT SoftPopUpHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPopUpHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNPBlooms(on: root)
        addDNPStems(on: root)
        addDNPLeaves(on: root)
        addDNPBees(on: root)
        addDNPDew(on: root)
        addDNPGrass(on: root)
        addDNPButterfly(on: root)
        addDNPStone(on: root)
        addDNPSoil(on: root)
        addDNPCloth(on: root)
        addDNPBase(on: root)
        addDNPShadow(on: root)
        polishSoftPopUpHeadMossCrestMaterials(on: root)
    }

    private static func addDNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPopUpHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNPStems(on root: SCNNode) {
        if root.childNode(withName: "htDNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPopUpHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPopUpHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNPBees(on root: SCNNode) {
        if root.childNode(withName: "htDNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPopUpHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNPDew(on root: SCNNode) {
        if root.childNode(withName: "htDNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPopUpHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPopUpHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPopUpHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNPStone(on root: SCNNode) {
        if root.childNode(withName: "htDNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPopUpHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPopUpHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPopUpHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNPBase(on root: SCNNode) {
        if root.childNode(withName: "htDNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPopUpHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPopUpHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPopUpHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
