import SceneKit
import UIKit

/// Soft HT SoftDuckbillSnipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuckbillSnipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVPBlooms(on: root)
        addEVPStems(on: root)
        addEVPLeaves(on: root)
        addEVPBees(on: root)
        addEVPDew(on: root)
        addEVPGrass(on: root)
        addEVPButterfly(on: root)
        addEVPStone(on: root)
        addEVPSoil(on: root)
        addEVPCloth(on: root)
        addEVPBase(on: root)
        addEVPShadow(on: root)
        polishSoftDuckbillSnipMossCrestMaterials(on: root)
    }

    private static func addEVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuckbillSnipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVPStems(on root: SCNNode) {
        if root.childNode(withName: "htEVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuckbillSnipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuckbillSnipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVPBees(on root: SCNNode) {
        if root.childNode(withName: "htEVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuckbillSnipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVPDew(on root: SCNNode) {
        if root.childNode(withName: "htEVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuckbillSnipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuckbillSnipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuckbillSnipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVPStone(on root: SCNNode) {
        if root.childNode(withName: "htEVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuckbillSnipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuckbillSnipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuckbillSnipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVPBase(on root: SCNNode) {
        if root.childNode(withName: "htEVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuckbillSnipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDuckbillSnipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuckbillSnipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
