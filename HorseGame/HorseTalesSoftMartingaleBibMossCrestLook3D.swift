import SceneKit
import UIKit

/// Soft HT SoftMartingaleBibMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleBibMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXPBlooms(on: root)
        addHXPStems(on: root)
        addHXPLeaves(on: root)
        addHXPBees(on: root)
        addHXPDew(on: root)
        addHXPGrass(on: root)
        addHXPButterfly(on: root)
        addHXPStone(on: root)
        addHXPSoil(on: root)
        addHXPCloth(on: root)
        addHXPBase(on: root)
        addHXPShadow(on: root)
        polishSoftMartingaleBibMossCrestMaterials(on: root)
    }

    private static func addHXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleBibMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXPStems(on root: SCNNode) {
        if root.childNode(withName: "htHXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleBibMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleBibMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXPBees(on root: SCNNode) {
        if root.childNode(withName: "htHXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleBibMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXPDew(on root: SCNNode) {
        if root.childNode(withName: "htHXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleBibMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleBibMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleBibMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXPStone(on root: SCNNode) {
        if root.childNode(withName: "htHXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleBibMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleBibMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleBibMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXPBase(on root: SCNNode) {
        if root.childNode(withName: "htHXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleBibMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMartingaleBibMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleBibMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
